struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let lum = dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114));
    let poster = floor(c.rgb * 4.0) / 4.0;
    var out = mix(c.rgb, poster * 1.12, a * 0.8);
    for (var k: i32 = 0; k < 6; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 591.0);
        let centre = vec2<f32>(fract(r + floor(t * 0.7) * 0.37) * aspect, hash(vec2<f32>(n, 2.0), 593.0));
        let d = p - centre;
        let burst = exp(-abs(length(d) - 0.05 - 0.02 * cos(atan2(d.y, d.x) * 9.0)) / 0.012);
        out += params.color.rgb * burst * a * 0.8;
    }
    return vec4<f32>(out + vec3<f32>(lum) * 0.0, c.a);
}

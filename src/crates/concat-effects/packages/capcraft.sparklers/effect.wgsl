struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var light = vec3<f32>(0.0);
    for (var k: i32 = 0; k < 5; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 521.0);
        let centre = vec2<f32>(fract(r + sin(t * 0.5 + n * 2.0) * 0.05) * aspect, 0.3 + hash(vec2<f32>(n, 2.0), 523.0) * 0.45);
        let d = p - centre;
        let ang = atan2(d.y, d.x);
        let spikes = pow(0.5 + 0.5 * sin(ang * 18.0 + t * 22.0 + n * 7.0), 6.0);
        light += params.color.rgb * (exp(-length(d) / 0.012) + spikes * exp(-length(d) / 0.09) * 0.8);
    }
    return vec4<f32>(c.rgb + light * a, c.a);
}

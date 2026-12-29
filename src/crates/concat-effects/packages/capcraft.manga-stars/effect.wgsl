struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let gray = dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114));
    var rgb = mix(c.rgb, vec3<f32>(clamp((gray - 0.5) * 1.25 + 0.5, 0.0, 1.0)), a * 0.85);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    var light = 0.0;
    for (var k: i32 = 0; k < 16; k++) {
        let n = f32(k);
        let clock = t * 0.55 + n * 0.23;
        let cycle = floor(clock);
        let q = fract(clock);
        let at = vec2<f32>(hash(vec2<f32>(n, cycle), 441.0) * aspect, hash(vec2<f32>(n, cycle), 443.0));
        let d = abs(p - at);
        let size = 0.045 * sin(q * 3.14159);
        light += (exp(-d.x / 0.003) * exp(-d.y / max(size, 0.001))
            + exp(-d.y / 0.003) * exp(-d.x / max(size, 0.001))) * sin(q * 3.14159);
    }
    return vec4<f32>(rgb + params.color.rgb * light * a, c.a);
}

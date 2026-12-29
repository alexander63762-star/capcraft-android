struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    var out = mix(c.rgb, params.color.rgb, (1.0 - uv.y) * a * 0.22);
    for (var k: i32 = 0; k < 20; k++) {
        let n = f32(k);
        let r = hash(vec2<f32>(n, 1.0), 1074.0);
        let s = hash(vec2<f32>(n, 2.0), 1076.0);
        let d = length(p - vec2<f32>(r * aspect, s));
        out = out + vec3<f32>(1.0) * exp(-d * d / 0.00015) * a * (0.5 + 0.5 * sin(t * 2.0 + n));
    }
    return vec4<f32>(out, c.a);
}

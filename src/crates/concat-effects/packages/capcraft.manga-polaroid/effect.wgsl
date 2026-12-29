struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let side = 0.07;
    let top = 0.06;
    let bottom = 0.2;
    let inner = vec2<f32>((uv.x - side) / (1.0 - side * 2.0), (uv.y - top) / (1.0 - top - bottom));
    var rgb = params.color.rgb * (0.92 + 0.08 * hash(floor(uv * 220.0), 431.0));
    if (inner.x >= 0.0 && inner.x <= 1.0 && inner.y >= 0.0 && inner.y <= 1.0) {
        let pic = sample(inner).rgb;
        let gray = dot(pic, vec3<f32>(0.299, 0.587, 0.114));
        let manga = clamp((gray - 0.5) * 1.35 + 0.52, 0.0, 1.0);
        rgb = vec3<f32>(manga);
    }
    let tape_l = step(abs(uv.x - 0.1) + abs(uv.y - 0.035) * 2.2, 0.09);
    let tape_r = step(abs(uv.x - 0.9) + abs(uv.y - 0.035) * 2.2, 0.09);
    rgb = mix(rgb, vec3<f32>(0.85, 0.8, 0.65), max(tape_l, tape_r) * 0.75);
    return vec4<f32>(mix(c.rgb, rgb, a), c.a);
}

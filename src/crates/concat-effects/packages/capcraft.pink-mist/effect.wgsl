struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let w = sin(p.x * 5.0 + t * 0.5 + sin(p.y * 8.0 + t * 0.3)) + sin(p.x * 9.0 - t * 0.35);
    let cloud = 0.55 + w * 0.22;
    let low = smoothstep(0.3, 1.0, uv.y);
    return vec4<f32>(mix(c.rgb, params.color.rgb, clamp(cloud * low * a, 0.0, 1.0)), c.a);
}

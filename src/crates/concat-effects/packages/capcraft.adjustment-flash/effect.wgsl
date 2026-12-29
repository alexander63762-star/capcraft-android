struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let cycle = fract(t * 0.45);
    let flash = exp(-cycle * 9.0) + exp(-abs(cycle - 0.5) * 14.0) * 0.6;
    let rgb = mix(c.rgb, params.color.rgb, clamp(flash, 0.0, 1.0) * 0.75 * a);
    return vec4<f32>(rgb, c.a);
}

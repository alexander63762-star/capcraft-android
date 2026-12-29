struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let slant = fract((uv.x + uv.y * 0.6) * 3.0 + sin(t * 0.5) * 0.05);
    let beam = smoothstep(0.0, 0.25, slant) * smoothstep(0.55, 0.3, slant);
    return vec4<f32>(c.rgb + params.color.rgb * beam * a * 0.25, c.a);
}

struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let tongue = 0.5 + 0.5 * sin(uv.x * 22.0 + sin(uv.y * 9.0 - t * 5.0) * 2.6);
    let height = 0.24 + tongue * 0.2;
    let flame = smoothstep(height, 0.0, 1.0 - uv.y) * (0.55 + tongue * 0.45);
    let tint = mix(params.color.rgb, vec3<f32>(0.55, 0.9, 1.0), flame);
    return vec4<f32>(c.rgb + tint * flame * a * 0.8, c.a);
}

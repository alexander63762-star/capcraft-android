struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let curtain = 0.5 + 0.5 * sin(uv.x * 9.0 + sin(uv.x * 4.0 + t) * 2.0 + t * 0.6);
    let band = smoothstep(0.55, 0.15, uv.y) * curtain;
    let tint = mix(params.color.rgb, vec3<f32>(0.6, 0.4, 1.0), uv.y * 1.6);
    return vec4<f32>(c.rgb + tint * band * a * 0.55, c.a);
}

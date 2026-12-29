struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let wave = 0.82 + sin(uv.x * 12.0 + t * 2.0) * 0.03 + sin(uv.x * 23.0 - t * 1.4) * 0.015;
    let sea = smoothstep(wave, wave + 0.02, uv.y);
    let foam = exp(-abs(uv.y - wave) / 0.008);
    var out = mix(c.rgb, params.color.rgb, sea * a * 0.6);
    out = mix(out, vec3<f32>(1.0), clamp(foam, 0.0, 1.0) * a * 0.7);
    return vec4<f32>(out, c.a);
}

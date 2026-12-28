struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let lum = clamp(dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114)), 0.0, 1.0);
    let heat = clamp(lum * (0.85 + 0.3 * a) + 0.04 * sin(t * 1.3 + uv.y * 9.0), 0.0, 1.0);
    var col = mix(vec3<f32>(0.02, 0.0, 0.12), vec3<f32>(0.45, 0.1, 0.7), smoothstep(0.0, 0.3, heat));
    col = mix(col, vec3<f32>(0.9, 0.15, 0.1), smoothstep(0.3, 0.55, heat));
    col = mix(col, vec3<f32>(1.0, 0.6, 0.1), smoothstep(0.55, 0.78, heat));
    col = mix(col, vec3<f32>(1.0, 0.98, 0.85), smoothstep(0.78, 1.0, heat));
    return vec4<f32>(mix(c.rgb, col, a), c.a);
}

struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let wisp = 0.5 + 0.5 * sin(uv.x * 16.0 + sin(uv.y * 7.0 - t * 1.6) * 3.0);
    let rise = smoothstep(1.0, 0.35, uv.y + sin(uv.x * 9.0 + t) * 0.05);
    let steam = wisp * wisp * rise;
    return vec4<f32>(mix(c.rgb, vec3<f32>(0.96, 0.97, 1.0), steam * a * 0.4), c.a);
}

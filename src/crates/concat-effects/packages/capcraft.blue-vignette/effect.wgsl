struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = length(uv - vec2<f32>(0.5));
    let m = smoothstep(0.35, 0.85, d);
    return vec4<f32>(mix(c.rgb, vec3<f32>(0.05, 0.15, 0.35), m * a * 0.7), c.a);
}

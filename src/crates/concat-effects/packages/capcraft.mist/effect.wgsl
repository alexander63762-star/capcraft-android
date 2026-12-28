struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let w1 = sin(p.x * 6.0 + t * 0.6 + sin(p.y * 9.0 + t * 0.3));
    let w2 = sin(p.x * 11.0 - t * 0.4 + sin(p.y * 17.0 - t * 0.5));
    let cloud = 0.55 + 0.25 * w1 + 0.2 * w2;
    let low = smoothstep(0.35, 1.0, uv.y);
    let out = mix(c.rgb, vec3<f32>(0.82, 0.86, 0.92), clamp(cloud * low * a, 0.0, 1.0));
    return vec4<f32>(out, c.a);
}

struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let ang = t * 0.4;
    let off = vec2<f32>(cos(ang), sin(ang)) * (1.0 + 2.0 * a) / frame.size;
    let w = vec3<f32>(0.299, 0.587, 0.114);
    let l1 = dot(sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let l2 = dot(sample(clamp(uv - off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let relief = clamp(0.5 + (l1 - l2) * 2.4, 0.0, 1.0);
    let carved = vec3<f32>(relief) * vec3<f32>(1.02, 0.99, 0.94);
    return vec4<f32>(mix(c.rgb, carved, a * 0.92), c.a);
}

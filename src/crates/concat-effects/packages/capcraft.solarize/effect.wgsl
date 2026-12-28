struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let thr = 0.48 + 0.18 * sin(t * 0.6);
    let mask = smoothstep(vec3<f32>(thr - 0.06), vec3<f32>(thr + 0.06), c.rgb);
    let flipped = mix(c.rgb, vec3<f32>(1.0) - c.rgb, mask);
    let lum = dot(flipped, vec3<f32>(0.299, 0.587, 0.114));
    let punchy = clamp(mix(vec3<f32>(lum), flipped, 1.15), vec3<f32>(0.0), vec3<f32>(1.0));
    return vec4<f32>(mix(c.rgb, punchy, a), c.a);
}

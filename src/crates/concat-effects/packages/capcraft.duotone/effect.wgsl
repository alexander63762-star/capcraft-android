struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let lum = clamp(dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114)), 0.0, 1.0);
    let drift = 0.5 + 0.5 * sin(t * 0.35);
    let shadow = mix(vec3<f32>(0.08, 0.1, 0.38), vec3<f32>(0.25, 0.05, 0.35), drift);
    let mid = mix(vec3<f32>(0.1, 0.55, 0.6), vec3<f32>(0.85, 0.35, 0.45), drift);
    let high = vec3<f32>(0.99, 0.92, 0.78);
    var duo = mix(shadow, mid, smoothstep(0.0, 0.55, lum));
    duo = mix(duo, high, smoothstep(0.55, 1.0, lum));
    return vec4<f32>(mix(c.rgb, duo, a), c.a);
}

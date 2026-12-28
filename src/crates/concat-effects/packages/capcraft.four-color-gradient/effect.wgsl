struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let sway = vec2<f32>(sin(t * 0.25), cos(t * 0.2)) * 0.05;
    let g = clamp(uv + sway, vec2<f32>(0.0), vec2<f32>(1.0));
    let top = mix(vec3<f32>(0.98, 0.45, 0.55), vec3<f32>(0.35, 0.75, 1.0), g.x);
    let bottom = mix(vec3<f32>(0.45, 0.9, 0.6), vec3<f32>(0.98, 0.8, 0.35), g.x);
    let grad = mix(top, bottom, g.y);
    let result = c.rgb * 0.55 + grad * 0.62;
    return vec4<f32>(mix(c.rgb, result, a * 0.8), c.a);
}

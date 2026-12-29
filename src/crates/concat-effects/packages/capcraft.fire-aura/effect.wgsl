struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let flame = sin(p.x * 14.0 + t * 6.0 + sin(p.x * 31.0 - t * 9.0) * 1.5) * 0.5 + 0.5;
    let top = 1.0 - flame * 0.35;
    let body = smoothstep(top - 0.25, top + 0.15, uv.y);
    let core = smoothstep(top + 0.05, 1.0, uv.y);
    let tint = mix(params.color.rgb, vec3<f32>(1.0, 0.8, 0.25), core);
    return vec4<f32>(c.rgb + tint * body * a * 0.75, c.a);
}

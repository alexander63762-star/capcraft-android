struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let horizon = 0.58;
    let below = step(horizon, uv.y);
    let depth = 1.0 / max(uv.y - horizon, 0.02);
    let gx = abs(fract((uv.x - 0.5) * depth * 0.55 + 0.5) - 0.5);
    let gz = abs(fract(depth * 0.35 - t * 0.9) - 0.5);
    let line = max(exp(-gx / 0.045), exp(-gz / 0.045)) * below;
    let fade = smoothstep(horizon, 0.72, uv.y);
    let tint = mix(params.color.rgb, vec3<f32>(0.25, 0.8, 1.0), uv.y);
    return vec4<f32>(c.rgb + tint * line * fade * a * 0.8, c.a);
}

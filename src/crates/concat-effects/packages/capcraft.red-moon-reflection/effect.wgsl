struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    if (params.amount < 0.5) { return sample(uv); }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let level = 0.62;
    var rgb = sample(uv).rgb;
    if (uv.y > level) {
        let depth = uv.y - level;
        let dx = sin(depth * 90.0 - t * 3.0) * 0.02 * (0.3 + depth * 2.0);
        let at = clamp(vec2<f32>(uv.x + dx, level - depth), vec2<f32>(0.0), vec2<f32>(1.0));
        rgb = mix(rgb, sample(at).rgb * vec3<f32>(0.85, 0.75, 0.9), a);
    }
    let d = distance(vec2<f32>(uv.x * aspect, uv.y), vec2<f32>(0.5 * aspect, 0.5));
    rgb = mix(rgb, params.color.rgb * 0.35, smoothstep(0.45, 0.95, d) * 0.55 * a);
    let moon = exp(-distance(vec2<f32>(uv.x * aspect, uv.y), vec2<f32>(0.72 * aspect, 0.16)) * 9.0);
    return vec4<f32>(rgb + params.color.rgb * moon * 0.35 * a, sample(uv).a);
}

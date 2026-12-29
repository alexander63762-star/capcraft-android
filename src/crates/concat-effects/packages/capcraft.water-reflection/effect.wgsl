struct Params { amount: f32, level: f32, waves: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let level = 0.2 + params.level / 100.0 * 0.7;
    if (uv.y <= level) {
        return c;
    }
    let depth = uv.y - level;
    let w = params.waves / 100.0;
    let phase = frame.time * 2.5;
    let dx = sin(depth * 140.0 / (1.0 + depth * 3.0) - phase) * 0.025 * w * (0.2 + depth * 2.0);
    let dy = sin(uv.x * 25.0 + depth * 60.0 - phase * 1.3) * 0.008 * w;
    let at = clamp(vec2<f32>(uv.x + dx, level - depth + dy), vec2<f32>(0.0), vec2<f32>(1.0));
    let mirrored = sample(at);
    let water = mirrored.rgb * params.color.rgb;
    return vec4<f32>(mix(c.rgb, water, params.amount / 100.0), c.a);
}

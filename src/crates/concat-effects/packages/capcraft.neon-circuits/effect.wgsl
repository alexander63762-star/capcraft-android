struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let grid = vec2<f32>(uv.x * 14.0, uv.y * 14.0);
    let cell = floor(grid);
    let f = fract(grid);
    let seed = hash(cell, 641.0);
    let trace = max(exp(-abs(f.y - 0.5) / 0.05) * step(0.5, seed), exp(-abs(f.x - 0.5) / 0.05) * step(seed, 0.5));
    let node = exp(-length(f - 0.5) / 0.09) * step(0.72, seed);
    let pulse = 0.6 + 0.4 * sin(t * 3.0 + seed * 16.0);
    return vec4<f32>(c.rgb + params.color.rgb * (trace * 0.55 + node) * pulse * a, c.a);
}

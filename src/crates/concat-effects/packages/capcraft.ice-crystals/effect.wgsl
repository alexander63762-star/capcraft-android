struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let cell = vec2<f32>(floor(uv.x * 9.0), floor(uv.y * 9.0));
    let f = vec2<f32>(fract(uv.x * 9.0), fract(uv.y * 9.0)) - 0.5;
    let seed = hash(cell, 561.0);
    let ang = atan2(f.y, f.x);
    let arms = pow(0.5 + 0.5 * cos(ang * 6.0 + seed * 6.28), 8.0);
    let crystal = arms * exp(-length(f) / 0.3) * step(0.45, seed);
    let edge = smoothstep(0.45, 0.05, min(min(uv.x, 1.0 - uv.x), min(uv.y, 1.0 - uv.y)));
    let glint = 0.7 + 0.3 * sin(t * 2.2 + seed * 14.0);
    return vec4<f32>(c.rgb + params.color.rgb * crystal * edge * glint * a * 0.8, c.a);
}

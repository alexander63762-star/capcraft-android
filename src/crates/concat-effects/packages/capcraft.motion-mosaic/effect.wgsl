struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let cells = mix(110.0, 26.0, a);
    let grid = vec2<f32>(cells * aspect, cells);
    let cell = floor(uv * grid);
    let tick = floor(t * 5.0);
    let jx = hash(cell, 811.0 + tick) - 0.5;
    let jy = hash(cell, 823.0 + tick) - 0.5;
    let trail = vec2<f32>(sin(t * 0.8), cos(t * 0.63)) * 0.012 * a;
    let centre = (cell + vec2<f32>(0.5)) / grid;
    let quv = clamp(centre + vec2<f32>(jx, jy) * 0.03 * a - trail, vec2<f32>(0.0), vec2<f32>(1.0));
    var block = sample(quv).rgb;
    let f = fract(uv * grid);
    let seam = min(min(f.x, 1.0 - f.x), min(f.y, 1.0 - f.y));
    block *= 0.82 + 0.18 * smoothstep(0.0, 0.09, seam);
    return vec4<f32>(mix(c.rgb, block, clamp(a * 1.2, 0.0, 1.0)), c.a);
}

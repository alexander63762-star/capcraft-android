struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let edge = min(min(p.x, aspect - p.x), min(uv.y, 1.0 - uv.y));
    let tick = floor(frame.time * (6.0 + params.speed / 100.0 * 12.0));
    let jag = sin((uv.x + uv.y) * 60.0 + tick * 7.0) * 0.012 + sin(uv.y * 130.0 + tick * 3.0) * 0.006;
    let d = abs(edge - 0.045 - jag);
    let arc = exp(-d / 0.0035) + exp(-d / 0.02) * 0.35;
    return vec4<f32>(c.rgb + params.color.rgb * arc * a * 1.2, c.a);
}

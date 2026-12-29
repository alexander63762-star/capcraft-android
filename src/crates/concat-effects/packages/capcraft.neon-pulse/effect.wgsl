struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
let edge = min(min(p.x, aspect - p.x), min(uv.y, 1.0 - uv.y));
    let beat = 0.5 + 0.5 * sin(t * 4.2);
    let width = 0.03 + beat * 0.05;
    let glow = exp(-edge / width) * (0.45 + beat * 0.75);
    let tint = mix(params.color.rgb, vec3<f32>(0.2, 0.85, 1.0), 0.5 + 0.5 * sin(t * 1.4));
    return vec4<f32>(c.rgb + tint * glow * a, c.a);
}

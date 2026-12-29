struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = p - vec2<f32>(0.5 * aspect, 0.5);
    let q = vec2<f32>(d.x, d.y * 1.7);
    let r = length(q);
    let ang = atan2(q.y, q.x);
    let arms = pow(0.5 + 0.5 * sin(ang * 2.0 + r * 16.0 - t * 0.7), 3.0);
    let disc = exp(-r / 0.34);
    let core = exp(-r / 0.09);
    let tint = mix(params.color.rgb, vec3<f32>(1.0, 0.8, 0.55), core);
    return vec4<f32>(c.rgb + tint * (arms * disc * 0.8 + core) * a, c.a);
}

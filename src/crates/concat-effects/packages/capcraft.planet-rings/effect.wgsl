struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let centre = vec2<f32>(0.76 * aspect, 0.24);
    let d = p - centre;
    let planet = 1.0 - smoothstep(0.1, 0.11, length(d));
    let shade = 0.65 + 0.35 * clamp(-d.x / 0.1, -1.0, 1.0);
    let ring_q = vec2<f32>(d.x * 0.94 + d.y * 0.34, -d.x * 0.34 + d.y * 0.94);
    let ring_r = length(vec2<f32>(ring_q.x, ring_q.y * 3.4));
    let ring = exp(-abs(ring_r - 0.19) / 0.016) + exp(-abs(ring_r - 0.24) / 0.01) * 0.6;
    let front = step(0.0, ring_q.y);
    var out = mix(c.rgb, params.color.rgb * shade, planet * a);
    out += vec3<f32>(0.95, 0.8, 0.55) * ring * (0.35 + front * 0.65) * a * 0.8;
    return vec4<f32>(out, c.a);
}

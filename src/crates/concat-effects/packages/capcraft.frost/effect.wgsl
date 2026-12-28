struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let corner = length(min(uv, 1.0 - uv));
    let creep = smoothstep(0.42, 0.05, corner + sin(uv.x * 24.0 + uv.y * 19.0) * 0.03);
    let grain = hash(floor(p * 160.0), 571.0);
    let sparkle = step(0.985, grain) * (0.6 + 0.4 * sin(t * 3.0 + grain * 40.0));
    return vec4<f32>(mix(c.rgb, vec3<f32>(0.88, 0.94, 1.0), creep * a * 0.55) + vec3<f32>(1.0) * sparkle * creep * a * 0.6, c.a);
}

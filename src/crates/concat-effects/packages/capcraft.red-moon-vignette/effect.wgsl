struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let d = distance(p, vec2<f32>(0.5 * aspect, 0.5));
    var rgb = mix(c.rgb, params.color.rgb * 0.3, smoothstep(0.4, 0.95, d) * 0.6 * a);
    rgb *= 1.0 - smoothstep(0.55, 1.05, d) * 0.35 * a;
    let moon_d = distance(p, vec2<f32>(0.78 * aspect, 0.15));
    let moon = smoothstep(0.14, 0.11, moon_d) + exp(-moon_d * 7.0) * 0.5;
    rgb += params.color.rgb * moon * (0.25 + 0.1 * sin(t * 0.8)) * a;
    return vec4<f32>(rgb, c.a);
}

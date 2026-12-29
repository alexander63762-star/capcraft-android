struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let lum = dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114));
    let sweep = 0.5 + 0.5 * sin(t * 0.7);
    let thr = mix(-0.25, 1.05, sweep);
    let keep = smoothstep(thr - 0.18, thr + 0.02, lum);
    let edge = exp(-abs(lum - thr) / 0.035);
    let faded = c.rgb * keep + params.color.rgb * edge * 0.35;
    return vec4<f32>(mix(c.rgb, faded, a), c.a);
}

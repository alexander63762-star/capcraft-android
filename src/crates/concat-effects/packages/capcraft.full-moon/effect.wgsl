struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let d = length(p - vec2<f32>(0.82 * aspect, 0.16));
    let disc = smoothstep(0.09, 0.085, d);
    let halo = exp(-d / 0.12) * 0.5;
    var out = c.rgb + vec3<f32>(0.95, 0.97, 1.0) * halo * a;
    out = mix(out, vec3<f32>(0.95, 0.97, 1.0), disc * a * 0.95);
    return vec4<f32>(out, c.a);
}

struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let lum = dot(c.rgb, vec3<f32>(0.299, 0.587, 0.114));
    let thr = 0.5 + 0.14 * sin(t * 0.5);
    let soft = 0.015 + 0.16 * (1.0 - a);
    let bw = smoothstep(thr - soft, thr + soft, lum);
    return vec4<f32>(mix(c.rgb, vec3<f32>(bw), a), c.a);
}

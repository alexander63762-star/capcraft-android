struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let t = frame.time * (0.2 + params.speed / 100.0 * 1.6);
    let a = params.amount / 100.0;
    let px = (1.0 + a) / frame.size;
    let w = vec3<f32>(0.299, 0.587, 0.114);
    let tl = dot(sample(clamp(uv + vec2<f32>(-px.x, -px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let tc = dot(sample(clamp(uv + vec2<f32>(0.0, -px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let tr = dot(sample(clamp(uv + vec2<f32>(px.x, -px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let ml = dot(sample(clamp(uv + vec2<f32>(-px.x, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let mr = dot(sample(clamp(uv + vec2<f32>(px.x, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let bl = dot(sample(clamp(uv + vec2<f32>(-px.x, px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let bc = dot(sample(clamp(uv + vec2<f32>(0.0, px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let br = dot(sample(clamp(uv + vec2<f32>(px.x, px.y), vec2<f32>(0.0), vec2<f32>(1.0))).rgb, w);
    let gx = (tr + 2.0 * mr + br) - (tl + 2.0 * ml + bl);
    let gy = (bl + 2.0 * bc + br) - (tl + 2.0 * tc + tr);
    let edge = clamp(length(vec2<f32>(gx, gy)) * (1.2 + 2.6 * a), 0.0, 1.0);
    let traced = vec3<f32>(edge) * vec3<f32>(0.85, 0.95, 1.05);
    return vec4<f32>(mix(c.rgb, traced, a), c.a);
}

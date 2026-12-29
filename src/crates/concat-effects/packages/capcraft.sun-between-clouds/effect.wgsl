struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.1 + params.speed / 100.0 * 0.8);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    var rgb = mix(c.rgb, vec3<f32>(0.55, 0.78, 0.95), (1.0 - uv.y) * 0.35 * a);
    let sun = vec2<f32>(0.5 * aspect, 0.3);
    let d = distance(p, sun);
    let ang = atan2(p.y - sun.y, p.x - sun.x);
    let rays = pow(0.5 + 0.5 * sin(ang * 12.0 + t * 0.6), 3.0) * exp(-d * 2.6);
    rgb += params.color.rgb * (rays * 0.45 + exp(-d * 4.5) * 0.7) * a;
    rgb = mix(rgb, vec3<f32>(1.0, 0.98, 0.9), smoothstep(0.13, 0.1, d) * a);
    var cloud = 0.0;
    for (var i = 0; i < 8; i = i + 1) {
        let fi = f32(i);
        let cx = fract(fi * 0.37 + t * 0.02 * (1.0 + fi * 0.15)) * (aspect + 0.5) - 0.25;
        let cy = 0.18 + fract(fi * 0.53) * 0.55;
        let q = vec2<f32>((p.x - cx) * 1.6, (p.y - cy) * 3.2);
        cloud = max(cloud, smoothstep(0.22, 0.08, length(q)));
    }
    rgb = mix(rgb, vec3<f32>(1.0), cloud * 0.75 * a);
    return vec4<f32>(rgb, c.a);
}

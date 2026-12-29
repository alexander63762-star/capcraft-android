struct Params { amount: f32, speed: f32, color: vec4<f32> }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    if (params.amount < 0.5) { return c; }
    let a = params.amount / 100.0;
    let t = frame.time * (0.1 + params.speed / 100.0 * 0.8);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = vec2<f32>(uv.x * aspect, uv.y);
    let sky = mix(vec3<f32>(0.98, 0.55, 0.35), vec3<f32>(0.45, 0.3, 0.65), 1.0 - uv.y);
    var rgb = mix(c.rgb, sky, 0.4 * a);
    let sun = vec2<f32>(0.5 * aspect, 0.72);
    let d = distance(p, sun);
    rgb += params.color.rgb * exp(-d * 3.2) * 0.65 * a;
    rgb = mix(rgb, vec3<f32>(1.0, 0.85, 0.6), smoothstep(0.16, 0.12, d) * a);
    var cloud = 0.0;
    var shade = 0.0;
    for (var i = 0; i < 8; i = i + 1) {
        let fi = f32(i);
        let cx = fract(fi * 0.41 + t * 0.025 * (1.0 + fi * 0.12)) * (aspect + 0.5) - 0.25;
        let cy = 0.15 + fract(fi * 0.61) * 0.6;
        let q = vec2<f32>((p.x - cx) * 1.5, (p.y - cy) * 3.4);
        let m = smoothstep(0.24, 0.09, length(q));
        cloud = max(cloud, m);
        shade = max(shade, m * fract(fi * 0.37));
    }
    let cloud_rgb = mix(vec3<f32>(1.0, 0.62, 0.55), vec3<f32>(0.85, 0.45, 0.7), shade);
    rgb = mix(rgb, cloud_rgb, cloud * 0.8 * a);
    return vec4<f32>(rgb, c.a);
}

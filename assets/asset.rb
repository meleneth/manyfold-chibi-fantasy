# frozen_string_literal: true
# Modular parts use the authored +Z-forward, +Y-up model space.
asset :mesh, "arm", source: "meshes/arm.obj"
asset :mesh, "axe_head", source: "meshes/axe_head.obj"
asset :mesh, "boot", source: "meshes/boot.obj"
asset :mesh, "bow", source: "meshes/bow.obj"
asset :mesh, "cape", source: "meshes/cape.obj"
asset :mesh, "eye", source: "meshes/eye.obj"
asset :mesh, "focus", source: "meshes/focus.obj"
asset :mesh, "head", source: "meshes/head.obj"
asset :mesh, "helmet", source: "meshes/helmet.obj"
asset :mesh, "horn", source: "meshes/horn.obj"
asset :mesh, "leather_cap", source: "meshes/leather_cap.obj"
asset :mesh, "leather_chest", source: "meshes/leather_chest.obj"
asset :mesh, "plate_chest", source: "meshes/plate_chest.obj"
asset :mesh, "shield", source: "meshes/shield.obj"
asset :mesh, "shoulder", source: "meshes/shoulder.obj"
asset :mesh, "staff", source: "meshes/staff.obj"
asset :mesh, "sword", source: "meshes/sword.obj"
asset :mesh, "sword_guard", source: "meshes/sword_guard.obj"
asset :mesh, "torso", source: "meshes/torso.obj"
asset :mesh, "wizard_hat", source: "meshes/wizard_hat.obj"
asset :texture, "characters/accent", source: "textures/characters/accent.png"
asset :texture, "characters/cloth", source: "textures/characters/cloth.png"
asset :texture, "characters/hair", source: "textures/characters/hair.png"
asset :texture, "characters/leather", source: "textures/characters/leather.png"
asset :texture, "characters/parts/arm", source: "textures/characters/parts/arm.png"
asset :texture, "characters/parts/axe_head", source: "textures/characters/parts/axe_head.png"
asset :texture, "characters/parts/boot", source: "textures/characters/parts/boot.png"
asset :texture, "characters/parts/bow", source: "textures/characters/parts/bow.png"
asset :texture, "characters/parts/cape", source: "textures/characters/parts/cape.png"
asset :texture, "characters/parts/eye", source: "textures/characters/parts/eye.png"
asset :texture, "characters/parts/focus", source: "textures/characters/parts/focus.png"
asset :texture, "characters/parts/head", source: "textures/characters/parts/head.png"
asset :texture, "characters/parts/helmet", source: "textures/characters/parts/helmet.png"
asset :texture, "characters/parts/leather_cap", source: "textures/characters/parts/leather_cap.png"
asset :texture, "characters/parts/leather_chest", source: "textures/characters/parts/leather_chest.png"
asset :texture, "characters/parts/plate_chest", source: "textures/characters/parts/plate_chest.png"
asset :texture, "characters/parts/shield", source: "textures/characters/parts/shield.png"
asset :texture, "characters/parts/shoulder", source: "textures/characters/parts/shoulder.png"
asset :texture, "characters/parts/staff", source: "textures/characters/parts/staff.png"
asset :texture, "characters/parts/sword", source: "textures/characters/parts/sword.png"
asset :texture, "characters/parts/sword_guard", source: "textures/characters/parts/sword_guard.png"
asset :texture, "characters/parts/torso", source: "textures/characters/parts/torso.png"
asset :texture, "characters/parts/wizard_hat", source: "textures/characters/parts/wizard_hat.png"

skeleton :humanoid do
  bone :root
  bone :pelvis, parent: :root, translation: [0, 0.50, 0]
  bone :spine, parent: :pelvis, translation: [0, 0.25, 0]
  bone :head, parent: :spine, translation: [0, 0.56, 0]
  mirror :left, :right do
    bone :shoulder, parent: :spine, translation: [-0.57, 0.16, 0]
    bone :elbow, parent: :shoulder, translation: [-0.01, -0.23, 0]
    bone :hand, parent: :elbow, translation: [-0.14, -0.17, 0.04]
    bone :hip, parent: :pelvis, translation: [-0.26, 0, 0]
    bone :knee, parent: :hip, translation: [0, -0.16, 0]
    bone :foot, parent: :knee, translation: [0, -0.13, 0]
  end
  socket :helmet, bone: :head, translation: [0, 0.31, 0]
  socket :chestplate, bone: :spine
  socket :cloak, bone: :spine, translation: [0, 0.20, -0.25]
  socket :weapon, bone: :right_hand, translation: [0.08, 0.19, -0.04]
  socket :shield, bone: :left_hand, translation: [-0.04, 0.18, 0.18]
  socket :ornaments, bone: :pelvis
end

animation :humanoid_idle, rig: :humanoid, duration: 2400, loop: true, transition: 140 do
  marker :breath_cycle, 0
  marker :breath_peak, 600
  track :pelvis do
    keyframe 600, translation: [-0.025, 0.025, 0]
    keyframe 1200, translation: [0, 0.012, 0]
    keyframe 1800, translation: [0.025, 0.025, 0]
    keyframe 2400, translation: [0, 0, 0]
  end
  track :spine do
    keyframe 600, rotation: [-3, 0, -2], scale: [1.02, 1.018, 1.035]
    keyframe 1800, rotation: [-3, 0, 2], scale: [1.02, 1.018, 1.035]
    keyframe 2400, rotation: [0, 0, 0], scale: [1, 1, 1]
  end
  track :head do
    keyframe 750, rotation: [1, -5, 1]
    keyframe 1750, rotation: [2, 6, -1]
    keyframe 2400, rotation: [0, 0, 0]
  end
end

animation :humanoid_swing, rig: :humanoid, duration: 520, transition: 55 do
  track :spine do
    keyframe 145, rotation: [-5, 28, -5]
    keyframe 265, rotation: [10, -34, 6]
    keyframe 355, rotation: [8, -21, 5]
    keyframe 520, rotation: [0, 0, 0]
  end
  track :right_shoulder do
    keyframe 145, rotation: [-37, 10, 28]
    keyframe 265, rotation: [61, -40, -26]
    keyframe 355, rotation: [40, -22, -17]
    keyframe 520, rotation: [0, 0, 0]
  end
  track :right_elbow do
    keyframe 145, rotation: [-26, 0, 13]
    keyframe 265, rotation: [28, 0, -8]
    keyframe 520, rotation: [0, 0, 0]
  end
  track :right_hand do
    keyframe 145, rotation: [-20, 0, 0]
    keyframe 265, rotation: [26, -25, 8]
    keyframe 520, rotation: [0, 0, 0]
  end
  track :left_shoulder do
    keyframe 145, rotation: [24, 0, 8]
    keyframe 265, rotation: [-21, 0, 12]
    keyframe 520, rotation: [0, 0, 0]
  end
  marker :follow_through, 265
end

animation :humanoid_cast, rig: :humanoid, duration: 760, transition: 80 do
  track :spine do
    keyframe 300, rotation: [-11, 0, 0]
    keyframe 490, rotation: [7, 0, 0]
    keyframe 760, rotation: [0, 0, 0]
  end
  { left: -1, right: 1 }.each do |side, sign|
    track :"#{side}_shoulder" do
      keyframe 300, rotation: [42, 0, sign * 39]
      keyframe 490, rotation: [61, 0, -sign * 12]
      keyframe 760, rotation: [0, 0, 0]
    end
    track :"#{side}_elbow" do
      keyframe 300, rotation: [31, sign * 15, 0]
      keyframe 490, rotation: [10, 0, 0]
      keyframe 760, rotation: [0, 0, 0]
    end
  end
end

animation :humanoid_hit, rig: :humanoid, layer: :impact, additive: true,
          duration: 260, transition: 35, mask: { spine: 1, head: 0.8, left_shoulder: 0.45, right_shoulder: 0.45 } do
  marker :flinch_peak, 75
  track :spine do
    keyframe 75, rotation: [-14, 0, 8], translation: [0, 0, -0.08]
    keyframe 260, rotation: [0, 0, 0], translation: [0, 0, 0]
  end
  track :head do
    keyframe 75, rotation: [-17, 0, 0]
    keyframe 260, rotation: [0, 0, 0]
  end
  %i[left_shoulder right_shoulder].each do |joint|
    track joint do
      keyframe 75, rotation: [-14, 0, 0]
      keyframe 260, rotation: [0, 0, 0]
    end
  end
end

animation :humanoid_fall, rig: :humanoid, duration: 580, transition: 65 do
  track :pelvis do
    keyframe 160, translation: [0, -0.15, 0.05], rotation: [14, 0, -4]
    keyframe 410, translation: [0, -0.28, -0.22], rotation: [-75, 0, 7]
    keyframe 580, translation: [0, -0.30, -0.26], rotation: [-87, 0, 5]
  end
  track :spine do
    keyframe 160, rotation: [21, 0, 0]
    keyframe 580, rotation: [0, 0, 0]
  end
  %i[left_knee right_knee].each do |joint|
    track joint do
      keyframe 200, rotation: [25, 0, 0]
      keyframe 580, rotation: [4, 0, 0]
    end
  end
end

model :chibi do
  skeleton :humanoid
  part :torso, attach_to: :chestplate, shape: :oval, mesh: :torso, texture: "characters/parts/torso", at: [0,0.75,0], size: [0.53,0.61,0.38], material: :cloth, tint: [0.40,0.63,0.95]
  part :head, attach_to: :head, shape: :oval, mesh: :head, texture: "characters/parts/head", at: [0,1.55,0], size: [0.63,0.61,0.54], material: :cloth, tint: [1,0.86,0.72]
  part :helmet, attach_to: :helmet, shape: :oval, mesh: :helmet, texture: "characters/parts/helmet", at: [0,1.90,0], size: [0.66,0.35,0.57], material: :metal, tint: [0.40,0.63,0.95]
  %i[left right].zip([-1,1]).each do |side, sign|
    part :"#{side}_boot", attach_to: :"#{side}_foot", shape: :oval, mesh: :boot, texture: "characters/parts/boot", at: [sign*0.26,0.23,0], size: [0.23,0.25,0.31], material: :cloth, tint: [0.43,0.32,0.25]
    part :"#{side}_shoulder", attach_to: :"#{side}_shoulder", shape: :oval, mesh: :shoulder, texture: "characters/parts/shoulder", at: [sign*0.58,0.91,0], size: [0.25,0.24,0.26], material: :metal, tint: [0.40,0.63,0.95]
    part :"#{side}_arm", attach_to: :"#{side}_elbow", shape: :oval, mesh: :arm, texture: "characters/parts/arm", at: [sign*0.58,0.62,0], size: [0.18,0.34,0.18], material: :cloth, tint: [1,0.86,0.72]
    part :"#{side}_eye", attach_to: :head, shape: :oval, mesh: :eye, texture: "characters/parts/eye", at: [sign*0.22,1.58,0.50], size: [0.078,0.10,0.045], material: :cloth, tint: [0.11,0.12,0.10]
  end
  part :shield, attach_to: :shield, shape: :oval, mesh: :shield, texture: "characters/parts/shield", at: [-0.76,0.69,0.22], size: [0.36,0.49,0.12], material: :metal, tint: [0.4,0.63,0.95]
  part :sword, attach_to: :weapon, shape: :box, mesh: :sword, texture: "characters/parts/sword", at: [0.80,1.03,0], size: [0.14,0.71,0.13], material: :metal, tint: [0.95,0.97,1]
  part :sword_guard, attach_to: :weapon, shape: :box, mesh: :sword_guard, texture: "characters/parts/sword_guard", at: [0.80,0.70,0], size: [0.22,0.08,0.12], material: :metal, tint: [0.92,0.66,0.29]
end

model :gear_variants do
  skeleton :humanoid
  part :cloth_helm, attach_to: :helmet, shape: :oval, mesh: :wizard_hat, texture: "characters/parts/wizard_hat", at: [0,2.45,0], size: [0.88,0.35,0.79], material: :cloth, tint: [0.49,0.35,0.82]
  part :leather_helm, attach_to: :helmet, shape: :oval, mesh: :leather_cap, texture: "characters/parts/leather_cap", at: [0,1.91,0], size: [0.67,0.32,0.58], material: :cloth, tint: [0.64,0.40,0.24]
  part :plate_chest, attach_to: :chestplate, shape: :oval, mesh: :plate_chest, texture: "characters/parts/plate_chest", at: [0,0.75,0], size: [0.56,0.60,0.40], material: :metal, tint: [0.72,0.78,0.89]
  part :leather_chest, attach_to: :chestplate, shape: :oval, mesh: :leather_chest, texture: "characters/parts/leather_chest", at: [0,0.75,0], size: [0.55,0.60,0.40], material: :cloth, tint: [0.68,0.43,0.26]
  part :axe, attach_to: :weapon, shape: :oval, mesh: :axe_head, texture: "characters/parts/axe_head", at: [0.80,1.35,0], size: [0.36,0.34,0.19], material: :metal, tint: [0.88,0.90,0.94]
  part :staff, attach_to: :weapon, shape: :oval, mesh: :staff, texture: "characters/parts/staff", at: [0.80,1.02,0], size: [0.24,0.97,0.24], material: :cloth, tint: [0.75,0.52,0.25]
  part :bow, attach_to: :weapon, shape: :oval, mesh: :bow, texture: "characters/parts/bow", at: [0.80,0.95,0], size: [0.32,0.75,0.19], material: :cloth, tint: [0.83,0.58,0.28]
  part :focus, attach_to: :shield, shape: :oval, mesh: :focus, texture: "characters/parts/focus", at: [-0.76,0.8,0.16], size: [0.24,0.24,0.24], material: :metal, tint: [0.57,0.83,1.0]
  part :cape, attach_to: :cloak, shape: :oval, mesh: :cape, texture: "characters/parts/cape", at: [0,0.96,-0.46], size: [0.54,0.39,0.18], material: :cloth, tint: [0.48,0.22,0.65]
end

model :hero_details do
  skeleton :humanoid
  part :hair_short, attach_to: :head, shape: :oval, mesh: :head, at: [0,1.90,-0.14], size: [0.55,0.27,0.47], material: :cloth, tint: [0.23,0.12,0.07]
  part :hair_long, attach_to: :head, shape: :oval, mesh: :head, at: [0,1.56,-0.40], size: [0.49,0.55,0.25], material: :cloth, tint: [0.75,0.47,0.16]
  part :hair_crest, attach_to: :head, shape: :oval, mesh: :horn, at: [0,1.99,-0.08], size: [0.20,0.36,0.35], material: :cloth, tint: [0.28,0.18,0.12]
  part :beard, attach_to: :head, shape: :oval, mesh: :head, at: [0,1.28,0.43], size: [0.28,0.23,0.15], material: :cloth, tint: [0.29,0.17,0.10]
  part :robe_skirt, attach_to: :ornaments, shape: :oval, mesh: :cape, at: [0,0.43,0], size: [0.55,0.48,0.38], material: :cloth, tint: [0.36,0.25,0.68]
  part :robe_sash, attach_to: :ornaments, shape: :oval, at: [0,0.67,0], size: [0.55,0.09,0.40], material: :cloth, tint: [0.90,0.72,0.33]
  part :leather_belt, attach_to: :ornaments, shape: :oval, at: [0,0.55,0], size: [0.55,0.10,0.41], material: :cloth, tint: [0.30,0.17,0.09]
  part :leather_buckle, attach_to: :ornaments, shape: :box, at: [0,0.55,0.42], size: [0.18,0.16,0.08], material: :metal, tint: [0.78,0.58,0.26]
  part :plate_crest, attach_to: :chestplate, shape: :oval, mesh: :focus, at: [0,0.93,0.40], size: [0.18,0.23,0.10], material: :metal, tint: [0.95,0.73,0.29]
  part :staff_gem, attach_to: :weapon, shape: :oval, mesh: :focus, at: [0.80,1.92,0], size: [0.17,0.23,0.17], material: :metal, tint: [0.48,0.94,1]
  part :blade_gem, attach_to: :weapon, shape: :oval, mesh: :focus, at: [0.80,0.76,0.11], size: [0.09,0.11,0.06], material: :metal, tint: [0.61,0.83,1]
end

asset_set :character_textures, includes: %w[
  texture:characters/accent
  texture:characters/cloth
  texture:characters/hair
  texture:characters/leather
  texture:characters/parts/arm
  texture:characters/parts/axe_head
  texture:characters/parts/boot
  texture:characters/parts/bow
  texture:characters/parts/cape
  texture:characters/parts/eye
  texture:characters/parts/focus
  texture:characters/parts/head
  texture:characters/parts/helmet
  texture:characters/parts/leather_cap
  texture:characters/parts/leather_chest
  texture:characters/parts/plate_chest
  texture:characters/parts/shield
  texture:characters/parts/shoulder
  texture:characters/parts/staff
  texture:characters/parts/sword
  texture:characters/parts/sword_guard
  texture:characters/parts/torso
  texture:characters/parts/wizard_hat
]

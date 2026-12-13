import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第六十四条（节选）　常务委员会工作机构可以对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_fcaf3647d60e_64 : Rule :=
  ⟨"常务委员会工作机构", .permission, "对市人民代表大会及其常务委员会制定的地方性法规具体应用的询问予以答复，并报常务委员会备案"⟩
theorem rule_fcaf3647d60e_64 (s allSeen : Fact) (xs : List Entry) :
    (review check_fcaf3647d60e_64 s allSeen xs = positive check_fcaf3647d60e_64.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fcaf3647d60e_64 x) ∧
    (review check_fcaf3647d60e_64 s allSeen xs = negative check_fcaf3647d60e_64.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fcaf3647d60e_64 xs = .no) :=
  ⟨positive_iff check_fcaf3647d60e_64 s allSeen xs, negative_iff check_fcaf3647d60e_64 s allSeen xs⟩
example : tests check_fcaf3647d60e_64 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第六条（节选）　电力、燃气、水务、通信等相关单位应当根据产权归属，做好既有住宅加装电梯涉及的管线迁改等相关配套服务工作。
义务履行逐份记录核对
-/
def check_4f107cc1857d_6 : Rule :=
  ⟨"电力、燃气、水务、通信等相关单位", .duty, "根据产权归属，做好既有住宅加装电梯涉及的管线迁改等相关配套服务工作"⟩
theorem rule_4f107cc1857d_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_4f107cc1857d_6 s allSeen xs = positive check_4f107cc1857d_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4f107cc1857d_6 x) ∧
    (review check_4f107cc1857d_6 s allSeen xs = negative check_4f107cc1857d_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4f107cc1857d_6 xs = .no) :=
  ⟨positive_iff check_4f107cc1857d_6 s allSeen xs, negative_iff check_4f107cc1857d_6 s allSeen xs⟩
example : tests check_4f107cc1857d_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

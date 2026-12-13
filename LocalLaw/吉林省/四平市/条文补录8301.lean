import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_039b165116c3_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_039b165116c3_1 (e : Point → Fact) :
    review check_039b165116c3_1 e = .consistent ↔
    e (.aim check_039b165116c3_1.purpose) = .yes ∧ e (.localFacts check_039b165116c3_1.locality) = .yes ∧
    (∀ s ∈ check_039b165116c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_039b165116c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_039b165116c3_1 e
example : tests check_039b165116c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第一条（节选）　为加强城市供热用热管理，规范供热用热行为，保障和改善民生，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_efd72403a056_1 : Rule :=
  ⟨"加强城市供热用热管理，规范供热用热行为，保障和改善民生", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_efd72403a056_1 (e : Point → Fact) :
    review check_efd72403a056_1 e = .consistent ↔
    e (.aim check_efd72403a056_1.purpose) = .yes ∧ e (.localFacts check_efd72403a056_1.locality) = .yes ∧
    (∀ s ∈ check_efd72403a056_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_efd72403a056_1.general, e (.general s) = .yes) :=
  consistent_iff check_efd72403a056_1 e
example : tests check_efd72403a056_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第一条（节选）　为了规范小广告发布行为，改善市容市貌和人居环境，促进城市文明建设，根据《吉林省城市市容和环境卫生管理条例》等有关法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_c4fd5cca57f8_1 : Rule :=
  ⟨"规范小广告发布行为，改善市容市貌和人居环境，促进城市文明建设", ["吉林省城市市容和环境卫生管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_c4fd5cca57f8_1 (e : Point → Fact) :
    review check_c4fd5cca57f8_1 e = .consistent ↔
    e (.aim check_c4fd5cca57f8_1.purpose) = .yes ∧ e (.localFacts check_c4fd5cca57f8_1.locality) = .yes ∧
    (∀ s ∈ check_c4fd5cca57f8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c4fd5cca57f8_1.general, e (.general s) = .yes) :=
  consistent_iff check_c4fd5cca57f8_1 e
example : tests check_c4fd5cca57f8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第一条（节选）　为了加强住宅小区物业管理监督，规范物业服务行为，改善人民群众的生活和工作环境，根据《吉林省物业管理条例》等有关法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_b7b2a3de0bfb_1 : Rule :=
  ⟨"加强住宅小区物业管理监督，规范物业服务行为，改善人民群众的生活和工作环境", ["吉林省物业管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_b7b2a3de0bfb_1 (e : Point → Fact) :
    review check_b7b2a3de0bfb_1 e = .consistent ↔
    e (.aim check_b7b2a3de0bfb_1.purpose) = .yes ∧ e (.localFacts check_b7b2a3de0bfb_1.locality) = .yes ∧
    (∀ s ∈ check_b7b2a3de0bfb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7b2a3de0bfb_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7b2a3de0bfb_1 e
example : tests check_b7b2a3de0bfb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第一条（节选）　为了促进文明行为，践行社会主义核心价值观，推进社会主义精神文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_46b432d5a4a8_1 : Rule :=
  ⟨"促进文明行为，践行社会主义核心价值观，推进社会主义精神文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_46b432d5a4a8_1 (e : Point → Fact) :
    review check_46b432d5a4a8_1 e = .consistent ↔
    e (.aim check_46b432d5a4a8_1.purpose) = .yes ∧ e (.localFacts check_46b432d5a4a8_1.locality) = .yes ∧
    (∀ s ∈ check_46b432d5a4a8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_46b432d5a4a8_1.general, e (.general s) = .yes) :=
  consistent_iff check_46b432d5a4a8_1 e
example : tests check_46b432d5a4a8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第一条（节选）　为了化解矛盾纠纷，维护社会和谐稳定，建设平安四平，根据《吉林省多元化解纠纷促进条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_61c55e089472_1 : Rule :=
  ⟨"化解矛盾纠纷，维护社会和谐稳定，建设平安四平", ["吉林省多元化解纠纷促进条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_61c55e089472_1 (e : Point → Fact) :
    review check_61c55e089472_1 e = .consistent ↔
    e (.aim check_61c55e089472_1.purpose) = .yes ∧ e (.localFacts check_61c55e089472_1.locality) = .yes ∧
    (∀ s ∈ check_61c55e089472_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61c55e089472_1.general, e (.general s) = .yes) :=
  consistent_iff check_61c55e089472_1 e
example : tests check_61c55e089472_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

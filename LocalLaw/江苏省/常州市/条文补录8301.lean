import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第一条（节选）　为了规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和市容环境卫生，倡导文明养犬，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c36c09a03563_1 : Rule :=
  ⟨"规范养犬行为，保障公众健康和人身安全，维护社会公共秩序和市容环境卫生，倡导文明养犬", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c36c09a03563_1 (e : Point → Fact) :
    review check_c36c09a03563_1 e = .consistent ↔
    e (.aim check_c36c09a03563_1.purpose) = .yes ∧ e (.localFacts check_c36c09a03563_1.locality) = .yes ∧
    (∀ s ∈ check_c36c09a03563_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c36c09a03563_1.general, e (.general s) = .yes) :=
  consistent_iff check_c36c09a03563_1 e
example : tests check_c36c09a03563_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第一条（节选）　为了促进和规范居家养老服务，满足老年人居家养老服务需求，增进老年人福祉，推动养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6849e1409f67_1 : Rule :=
  ⟨"促进和规范居家养老服务，满足老年人居家养老服务需求，增进老年人福祉，推动养老服务高质量发展", ["中华人民共和国老年人权益保障法", "江苏省养老服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_6849e1409f67_1 (e : Point → Fact) :
    review check_6849e1409f67_1 e = .consistent ↔
    e (.aim check_6849e1409f67_1.purpose) = .yes ∧ e (.localFacts check_6849e1409f67_1.locality) = .yes ∧
    (∀ s ∈ check_6849e1409f67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6849e1409f67_1.general, e (.general s) = .yes) :=
  consistent_iff check_6849e1409f67_1 e
example : tests check_6849e1409f67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第一条（节选）　为了加强对焦溪古镇的保护，传承地方优秀历史文化遗产，彰显江南水乡特色，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_26eddc1a7457_1 : Rule :=
  ⟨"加强对焦溪古镇的保护，传承地方优秀历史文化遗产，彰显江南水乡特色", ["中华人民共和国文物保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_26eddc1a7457_1 (e : Point → Fact) :
    review check_26eddc1a7457_1 e = .consistent ↔
    e (.aim check_26eddc1a7457_1.purpose) = .yes ∧ e (.localFacts check_26eddc1a7457_1.locality) = .yes ∧
    (∀ s ∈ check_26eddc1a7457_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_26eddc1a7457_1.general, e (.general s) = .yes) :=
  consistent_iff check_26eddc1a7457_1 e
example : tests check_26eddc1a7457_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第一条（节选）　为了深入贯彻实施创新驱动发展战略，加快发展新质生产力，推动科技创新支撑和引领经济社会发展，打造长三角产业科技创新中心，加快国际化智造名城建设，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》、《江苏省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b13862ed2e0b_1 : Rule :=
  ⟨"深入贯彻实施创新驱动发展战略，加快发展新质生产力，推动科技创新支撑和引领经济社会发展，打造长三角产业科技创新中心，加快国际化智造名城建设", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法", "江苏省科学技术进步条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_b13862ed2e0b_1 (e : Point → Fact) :
    review check_b13862ed2e0b_1 e = .consistent ↔
    e (.aim check_b13862ed2e0b_1.purpose) = .yes ∧ e (.localFacts check_b13862ed2e0b_1.locality) = .yes ∧
    (∀ s ∈ check_b13862ed2e0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b13862ed2e0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_b13862ed2e0b_1 e
example : tests check_b13862ed2e0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement

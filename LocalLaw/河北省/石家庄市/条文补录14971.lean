import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第一条（节选）　为了加强医疗卫生设施规划和建设管理，合理配置和有效利用医疗卫生资源，满足人民群众医疗卫生服务需求，促进医疗卫生事业发展，根据《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8dcbb980fafe_1 : Rule :=
  ⟨["加强医疗卫生设施规划和建设管理，合理配置和有效利用医疗卫生资源，满足人民群众医疗卫生服务需求，促进医疗卫生事业发展"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_8dcbb980fafe_1 (e : Review) :
    linked check_8dcbb980fafe_1 e = true ↔ e.sameVersion = true ∧ check_8dcbb980fafe_1.goals ≠ [] ∧
      (∀ g ∈ check_8dcbb980fafe_1.goals, e.supported g = true) ∧
      (∀ s, check_8dcbb980fafe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8dcbb980fafe_1.background = some s → e.identified s = true) :=
  linked_iff check_8dcbb980fafe_1 e
set_option maxRecDepth 4096 in
example : tests check_8dcbb980fafe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第一条（节选）　为了提高城市管理水平，规范城市管理综合执法行为，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9a37abb5fb9a_1 : Rule :=
  ⟨["提高城市管理水平，规范城市管理综合执法行为，促进依法行政，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》等法律、法规", some "结合本市实际"⟩
theorem rule_9a37abb5fb9a_1 (e : Review) :
    linked check_9a37abb5fb9a_1 e = true ↔ e.sameVersion = true ∧ check_9a37abb5fb9a_1.goals ≠ [] ∧
      (∀ g ∈ check_9a37abb5fb9a_1.goals, e.supported g = true) ∧
      (∀ s, check_9a37abb5fb9a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a37abb5fb9a_1.background = some s → e.identified s = true) :=
  linked_iff check_9a37abb5fb9a_1 e
set_option maxRecDepth 4096 in
example : tests check_9a37abb5fb9a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

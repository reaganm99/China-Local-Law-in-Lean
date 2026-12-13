import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444db541d606f
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_74b8b6e1b7e0_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本市实际"⟩
theorem rule_74b8b6e1b7e0_1 (e : Review) :
    linked check_74b8b6e1b7e0_1 e = true ↔ e.sameVersion = true ∧ check_74b8b6e1b7e0_1.goals ≠ [] ∧
      (∀ g ∈ check_74b8b6e1b7e0_1.goals, e.supported g = true) ∧
      (∀ s, check_74b8b6e1b7e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_74b8b6e1b7e0_1.background = some s → e.identified s = true) :=
  linked_iff check_74b8b6e1b7e0_1 e
set_option maxRecDepth 4096 in
example : tests check_74b8b6e1b7e0_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广州市房地产中介服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857e5af1739
原文节选
第一条（节选）　为规范房地产中介服务行为，维护房地产市场秩序，保障房地产中介活动当事人的合法权益，根据《中华人民共和国城市房地产管理法》,结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8ecd6139c28_1 : Rule :=
  ⟨["规范房地产中介服务行为", "维护房地产市场秩序", "保障房地产中介活动当事人的合法权益"], some "根据《中华人民共和国城市房地产管理法》", some "结合本市实际情况"⟩
theorem rule_b8ecd6139c28_1 (e : Review) :
    linked check_b8ecd6139c28_1 e = true ↔ e.sameVersion = true ∧ check_b8ecd6139c28_1.goals ≠ [] ∧
      (∀ g ∈ check_b8ecd6139c28_1.goals, e.supported g = true) ∧
      (∀ s, check_b8ecd6139c28_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8ecd6139c28_1.background = some s → e.identified s = true) :=
  linked_iff check_b8ecd6139c28_1 e
set_option maxRecDepth 4096 in
example : tests check_b8ecd6139c28_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第一条（节选）　为了控制和减少吸烟造成的危害，净化卫生环境，保障公众的身体健康，提高城市文明水平，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_6da637f67460_1 : Rule :=
  ⟨["控制和减少吸烟造成的危害", "净化卫生环境", "保障公众的身体健康", "提高城市文明水平"], none, some "结合本市实际"⟩
theorem rule_6da637f67460_1 (e : Review) :
    linked check_6da637f67460_1 e = true ↔ e.sameVersion = true ∧ check_6da637f67460_1.goals ≠ [] ∧
      (∀ g ∈ check_6da637f67460_1.goals, e.supported g = true) ∧
      (∀ s, check_6da637f67460_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6da637f67460_1.background = some s → e.identified s = true) :=
  linked_iff check_6da637f67460_1 e
set_option maxRecDepth 4096 in
example : tests check_6da637f67460_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement

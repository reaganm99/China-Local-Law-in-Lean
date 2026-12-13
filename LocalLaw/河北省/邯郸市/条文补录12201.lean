import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《邯郸市村庄建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c
原文节选
第一条（节选）　为了规范村庄建设行为，改善农村生产、生活环境，促进农村产业发展和基础设施、公共设施建设，根据有关法律法规的规定，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_77217e2e99d3_1 : Rule :=
  ⟨["规范村庄建设行为", "改善农村生产、生活环境", "促进农村产业发展和基础设施、公共设施建设"], some "根据有关法律法规的规定", some "结合实际"⟩
theorem rule_77217e2e99d3_1 (e : Review) :
    linked check_77217e2e99d3_1 e = true ↔ e.sameVersion = true ∧ check_77217e2e99d3_1.goals ≠ [] ∧
      (∀ g ∈ check_77217e2e99d3_1.goals, e.supported g = true) ∧
      (∀ s, check_77217e2e99d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77217e2e99d3_1.background = some s → e.identified s = true) :=
  linked_iff check_77217e2e99d3_1 e
set_option maxRecDepth 4096 in
example : tests check_77217e2e99d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导见义勇为精神，鼓励见义勇为行为，维护见义勇为人员合法权益，依据《河北省奖励和保护见义勇为条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4c1e339b97ca_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "倡导见义勇为精神", "鼓励见义勇为行为", "维护见义勇为人员合法权益"], some "依据《河北省奖励和保护见义勇为条例》和有关法律法规", some "结合本市实际"⟩
theorem rule_4c1e339b97ca_1 (e : Review) :
    linked check_4c1e339b97ca_1 e = true ↔ e.sameVersion = true ∧ check_4c1e339b97ca_1.goals ≠ [] ∧
      (∀ g ∈ check_4c1e339b97ca_1.goals, e.supported g = true) ∧
      (∀ s, check_4c1e339b97ca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4c1e339b97ca_1.background = some s → e.identified s = true) :=
  linked_iff check_4c1e339b97ca_1 e
set_option maxRecDepth 4096 in
example : tests check_4c1e339b97ca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

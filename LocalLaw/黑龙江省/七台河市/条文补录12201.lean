import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第一条（节选）　为发挥我市“奥运冠军之城”品牌优势、短道速滑项目优势、冰天雪地资源优势，构建现代化冰雪产业体系，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_eddd041e01e6_1 : Rule :=
  ⟨["发挥我市“奥运冠军之城”品牌优势、短道速滑项目优势、冰天雪地资源优势", "构建现代化冰雪产业体系"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_eddd041e01e6_1 (e : Review) :
    linked check_eddd041e01e6_1 e = true ↔ e.sameVersion = true ∧ check_eddd041e01e6_1.goals ≠ [] ∧
      (∀ g ∈ check_eddd041e01e6_1.goals, e.supported g = true) ∧
      (∀ s, check_eddd041e01e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_eddd041e01e6_1.background = some s → e.identified s = true) :=
  linked_iff check_eddd041e01e6_1 e
set_option maxRecDepth 4096 in
example : tests check_eddd041e01e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善城市生态环境，建设绿色美丽宜居城市，增进人民身心健康，根据国务院《城市绿化条例》及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3394170469fc_1 : Rule :=
  ⟨["促进城市绿化事业发展", "保护和改善城市生态环境", "建设绿色美丽宜居城市", "增进人民身心健康"], some "根据国务院《城市绿化条例》及有关法律、法规", some "结合本市实际"⟩
theorem rule_3394170469fc_1 (e : Review) :
    linked check_3394170469fc_1 e = true ↔ e.sameVersion = true ∧ check_3394170469fc_1.goals ≠ [] ∧
      (∀ g ∈ check_3394170469fc_1.goals, e.supported g = true) ∧
      (∀ s, check_3394170469fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3394170469fc_1.background = some s → e.identified s = true) :=
  linked_iff check_3394170469fc_1 e
set_option maxRecDepth 4096 in
example : tests check_3394170469fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

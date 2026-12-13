import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第一条（节选）　为了加强宝塔山保护，规范宝塔山管理和利用行为，守护好中国革命的精神标识，根据《中华人民共和国文物保护法》《陕西省延安革命旧址保护条例》和有关法律法规，制定本条例。
制定目的与明列依据核对
-/
def check_f598022aefb8_1 : Rule :=
  ⟨["加强宝塔山保护", "规范宝塔山管理和利用行为", "守护好中国革命的精神标识"], some "根据《中华人民共和国文物保护法》《陕西省延安革命旧址保护条例》和有关法律法规", none⟩
theorem rule_f598022aefb8_1 (e : Review) :
    linked check_f598022aefb8_1 e = true ↔ e.sameVersion = true ∧ check_f598022aefb8_1.goals ≠ [] ∧
      (∀ g ∈ check_f598022aefb8_1.goals, e.supported g = true) ∧
      (∀ s, check_f598022aefb8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f598022aefb8_1.background = some s → e.identified s = true) :=
  linked_iff check_f598022aefb8_1 e
set_option maxRecDepth 4096 in
example : tests check_f598022aefb8_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第一条（节选）　为了实施《陕西省延安革命旧址保护条例》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_424ec1f04578_1 : Rule :=
  ⟨["实施《陕西省延安革命旧址保护条例》"], none, some "结合本市实际"⟩
theorem rule_424ec1f04578_1 (e : Review) :
    linked check_424ec1f04578_1 e = true ↔ e.sameVersion = true ∧ check_424ec1f04578_1.goals ≠ [] ∧
      (∀ g ∈ check_424ec1f04578_1.goals, e.supported g = true) ∧
      (∀ s, check_424ec1f04578_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_424ec1f04578_1.background = some s → e.identified s = true) :=
  linked_iff check_424ec1f04578_1 e
set_option maxRecDepth 4096 in
example : tests check_424ec1f04578_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第一条（节选）　为了规范行政审批中介服务行为，维护中介服务市场秩序，提高行政审批效率，优化营商环境，根据国务院《优化营商环境条例》、《陕西省优化营商环境条例》等有关法律法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_46148f3ee559_1 : Rule :=
  ⟨["规范行政审批中介服务行为", "维护中介服务市场秩序", "提高行政审批效率", "优化营商环境"], some "根据国务院《优化营商环境条例》、《陕西省优化营商环境条例》等有关法律法规", some "结合本市实际"⟩
theorem rule_46148f3ee559_1 (e : Review) :
    linked check_46148f3ee559_1 e = true ↔ e.sameVersion = true ∧ check_46148f3ee559_1.goals ≠ [] ∧
      (∀ g ∈ check_46148f3ee559_1.goals, e.supported g = true) ∧
      (∀ s, check_46148f3ee559_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_46148f3ee559_1.background = some s → e.identified s = true) :=
  linked_iff check_46148f3ee559_1 e
set_option maxRecDepth 4096 in
example : tests check_46148f3ee559_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第一条（节选）　为了加强魏长城保护，规范魏长城利用行为，传承长城文化和弘扬长城精神，根据《中华人民共和国文物保护法》、国务院《长城保护条例》等法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e7cd2e14b1ae_1 : Rule :=
  ⟨["加强魏长城保护", "规范魏长城利用行为", "传承长城文化和弘扬长城精神"], some "根据《中华人民共和国文物保护法》、国务院《长城保护条例》等法律法规", some "结合本市实际"⟩
theorem rule_e7cd2e14b1ae_1 (e : Review) :
    linked check_e7cd2e14b1ae_1 e = true ↔ e.sameVersion = true ∧ check_e7cd2e14b1ae_1.goals ≠ [] ∧
      (∀ g ∈ check_e7cd2e14b1ae_1.goals, e.supported g = true) ∧
      (∀ s, check_e7cd2e14b1ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e7cd2e14b1ae_1.background = some s → e.identified s = true) :=
  linked_iff check_e7cd2e14b1ae_1 e
set_option maxRecDepth 4096 in
example : tests check_e7cd2e14b1ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

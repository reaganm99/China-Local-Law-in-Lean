import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第三条（节选）　农民工人身损害救助服务应当贯彻以人民为中心的发展思想，弘扬社会主义核心价值观，坚持党委领导、政府主导、部门协同、社会参与、应助尽助、积极服务原则。
同一义务下的连续要求记录
-/
def check_f4e25d1c64d6_3 : Rule :=
  ⟨"农民工人身损害救助服务", ["贯彻以人民为中心的发展思想", "弘扬社会主义核心价值观", "坚持党委领导、政府主导、部门协同、社会参与、应助尽助、积极服务原则"]⟩
theorem rule_f4e25d1c64d6_3 (e : Evidence) :
    complete check_f4e25d1c64d6_3 e = true ↔ e.sameCase = true ∧ e.context check_f4e25d1c64d6_3.subject = .yes ∧
      (∃ a ∈ check_f4e25d1c64d6_3.actions, documented check_f4e25d1c64d6_3 e a = true) ∧
      ∀ a ∈ check_f4e25d1c64d6_3.actions, e.applicable a = .no ∨ documented check_f4e25d1c64d6_3 e a = true :=
  complete_iff check_f4e25d1c64d6_3 e
set_option maxRecDepth 4096 in
example : tests check_f4e25d1c64d6_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

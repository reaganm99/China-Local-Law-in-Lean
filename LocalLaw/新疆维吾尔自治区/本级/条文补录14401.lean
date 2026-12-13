import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第五条（节选）　自治区人民政府应当加强对卡山自然保护区工作的组织领导，建立健全工作协调机制，将卡山自然保护区划入生态保护红线，实行严格保护。
同一义务下的连续要求记录
-/
def check_0741402ce39f_5 : Rule :=
  ⟨"自治区人民政府", ["加强对卡山自然保护区工作的组织领导", "建立健全工作协调机制", "将卡山自然保护区划入生态保护红线", "实行严格保护"]⟩
theorem rule_0741402ce39f_5 (e : Evidence) :
    complete check_0741402ce39f_5 e = true ↔ e.sameCase = true ∧ e.context check_0741402ce39f_5.subject = .yes ∧
      (∃ a ∈ check_0741402ce39f_5.actions, documented check_0741402ce39f_5 e a = true) ∧
      ∀ a ∈ check_0741402ce39f_5.actions, e.applicable a = .no ∨ documented check_0741402ce39f_5 e a = true :=
  complete_iff check_0741402ce39f_5 e
set_option maxRecDepth 4096 in
example : tests check_0741402ce39f_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

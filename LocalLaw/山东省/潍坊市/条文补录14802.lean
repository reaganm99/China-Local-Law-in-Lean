import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第八条（节选）　广播、电视、报刊、网站、自媒体平台等各类新闻媒体应当加强红色文化资源保护的公益宣传，增强全社会对红色文化资源的保护意识。
同一义务下的连续要求记录
-/
def check_0aed0c475d80_8 : Rule :=
  ⟨"广播、电视、报刊、网站、自媒体平台等各类新闻媒体", ["加强红色文化资源保护的公益宣传", "增强全社会对红色文化资源的保护意识"]⟩
theorem rule_0aed0c475d80_8 (e : Evidence) :
    complete check_0aed0c475d80_8 e = true ↔ e.sameCase = true ∧ e.context check_0aed0c475d80_8.subject = .yes ∧
      (∃ a ∈ check_0aed0c475d80_8.actions, documented check_0aed0c475d80_8 e a = true) ∧
      ∀ a ∈ check_0aed0c475d80_8.actions, e.applicable a = .no ∨ documented check_0aed0c475d80_8 e a = true :=
  complete_iff check_0aed0c475d80_8 e
set_option maxRecDepth 4096 in
example : tests check_0aed0c475d80_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

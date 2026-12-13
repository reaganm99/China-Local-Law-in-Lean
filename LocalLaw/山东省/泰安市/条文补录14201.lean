import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第十五条（节选）　血站应当按照国家规定的献血者健康检查要求，对献血者免费进行健康检查。
同一义务下的连续要求记录
-/
def check_9d554cd35a04_15 : Rule :=
  ⟨"血站", ["按照国家规定的献血者健康检查要求", "对献血者免费进行健康检查"]⟩
theorem rule_9d554cd35a04_15 (e : Evidence) :
    complete check_9d554cd35a04_15 e = true ↔ e.sameCase = true ∧ e.context check_9d554cd35a04_15.subject = .yes ∧
      (∃ a ∈ check_9d554cd35a04_15.actions, documented check_9d554cd35a04_15 e a = true) ∧
      ∀ a ∈ check_9d554cd35a04_15.actions, e.applicable a = .no ∨ documented check_9d554cd35a04_15 e a = true :=
  complete_iff check_9d554cd35a04_15 e
set_option maxRecDepth 4096 in
example : tests check_9d554cd35a04_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

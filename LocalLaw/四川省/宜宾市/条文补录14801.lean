import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第二十八条（节选）　进入翠屏山的车辆应当服从翠屏山保护管理机构的统一管理，按照指定的线路行驶，在划定的停车区域停放。
同一义务下的连续要求记录
-/
def check_17c773133541_28 : Rule :=
  ⟨"进入翠屏山的车辆", ["服从翠屏山保护管理机构的统一管理", "按照指定的线路行驶", "在划定的停车区域停放"]⟩
theorem rule_17c773133541_28 (e : Evidence) :
    complete check_17c773133541_28 e = true ↔ e.sameCase = true ∧ e.context check_17c773133541_28.subject = .yes ∧
      (∃ a ∈ check_17c773133541_28.actions, documented check_17c773133541_28 e a = true) ∧
      ∀ a ∈ check_17c773133541_28.actions, e.applicable a = .no ∨ documented check_17c773133541_28 e a = true :=
  complete_iff check_17c773133541_28 e
set_option maxRecDepth 4096 in
example : tests check_17c773133541_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

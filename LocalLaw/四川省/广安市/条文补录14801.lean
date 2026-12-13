import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十三条（节选）　环境卫生设施的管理、使用单位应当做好维护、保养工作，保持设施完好和正常使用。
同一义务下的连续要求记录
-/
def check_74345f4028a3_33 : Rule :=
  ⟨"环境卫生设施的管理、使用单位", ["做好维护、保养工作", "保持设施完好和正常使用"]⟩
theorem rule_74345f4028a3_33 (e : Evidence) :
    complete check_74345f4028a3_33 e = true ↔ e.sameCase = true ∧ e.context check_74345f4028a3_33.subject = .yes ∧
      (∃ a ∈ check_74345f4028a3_33.actions, documented check_74345f4028a3_33 e a = true) ∧
      ∀ a ∈ check_74345f4028a3_33.actions, e.applicable a = .no ∨ documented check_74345f4028a3_33 e a = true :=
  complete_iff check_74345f4028a3_33 e
set_option maxRecDepth 4096 in
example : tests check_74345f4028a3_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

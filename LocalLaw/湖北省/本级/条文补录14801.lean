import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第二十八条（节选）　参与政治考核的工作人员应当严格执行国家和省有关规定、标准，对其作出的考核意见、考核结论负责。
同一义务下的连续要求记录
-/
def check_968c326561c4_28 : Rule :=
  ⟨"参与政治考核的工作人员", ["严格执行国家和省有关规定、标准", "对其作出的考核意见、考核结论负责"]⟩
theorem rule_968c326561c4_28 (e : Evidence) :
    complete check_968c326561c4_28 e = true ↔ e.sameCase = true ∧ e.context check_968c326561c4_28.subject = .yes ∧
      (∃ a ∈ check_968c326561c4_28.actions, documented check_968c326561c4_28 e a = true) ∧
      ∀ a ∈ check_968c326561c4_28.actions, e.applicable a = .no ∨ documented check_968c326561c4_28 e a = true :=
  complete_iff check_968c326561c4_28 e
set_option maxRecDepth 4096 in
example : tests check_968c326561c4_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

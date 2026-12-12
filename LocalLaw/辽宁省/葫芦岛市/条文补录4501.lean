import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十五条（节选）　市、县（市）区人民政府住房和城乡建设主管部门应当会同同级发展和改革、水利、交通运输、自然资源、城市管理等部门和单位，制定海绵城市年度建设计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_a7647e004743_15 : Rule := ⟨"市、县（市）区人民政府住房和城乡建设主管部门应当会同同级发展和改革、水利、交通运输、自然资源、城市管理等部门和单位，制定海绵城市年度建设计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_a7647e004743_15 (e : Evidence) : review check_a7647e004743_15 e = .met ↔ inOrder check_a7647e004743_15 e :=
  ordered_iff check_a7647e004743_15 e
example : tests check_a7647e004743_15 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

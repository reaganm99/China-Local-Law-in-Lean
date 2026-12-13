import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第二十九条（节选）　医疗机构、金融机构、公共服务企业等应当完善办事流程,简化办事程序,推进网上预约、网上办理等信息化、大数据技术应用,提供便捷高效服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_830dcdfbbb1d_29 : Rule :=
  ⟨"医疗机构、金融机构、公共服务企业等", "本分句依上下文确定的适用主体", "", "完善办事流程,简化办事程序,推进网上预约、网上办理等信息化、大数据技术应用,提供便捷高效服务", .duty⟩
theorem rule_830dcdfbbb1d_29 (e : Evidence) :
    review check_830dcdfbbb1d_29 e = outcome check_830dcdfbbb1d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_830dcdfbbb1d_29.context = .yes ∧ e.party check_830dcdfbbb1d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_830dcdfbbb1d_29.action = .yes ∧ qualification check_830dcdfbbb1d_29 e = .yes :=
  review_iff check_830dcdfbbb1d_29 e
example : tests check_830dcdfbbb1d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

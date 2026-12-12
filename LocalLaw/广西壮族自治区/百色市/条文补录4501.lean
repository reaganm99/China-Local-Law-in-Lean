import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《百色市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68fbbce133d9
原文节选
第十条（节选）　市人民政府商务主管部门会同市场监督管理、自然资源、住房城乡建设、城市管理、农业农村、生态环境、消防等有关部门制定农贸市场建设规范，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_a218b639cc4c_10 : Rule := ⟨"市人民政府商务主管部门会同市场监督管理、自然资源、住房城乡建设、城市管理、农业农村、生态环境、消防等有关部门制定农贸市场建设规范，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_a218b639cc4c_10 (e : Evidence) : review check_a218b639cc4c_10 e = .met ↔ inOrder check_a218b639cc4c_10 e :=
  ordered_iff check_a218b639cc4c_10 e
example : tests check_a218b639cc4c_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《百色市澄碧河水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b68486c282aa0
原文节选
第四条（节选）　水库水质保护范围划分为水库饮用水水源一级保护区、二级保护区和准保护区，具体范围的划定和调整由市人民政府提出方案，报自治区人民政府批准后公布。
报批后单项程序核对
-/
def check_1f6e60c8bd0c_4 : Rule := ⟨"水库水质保护范围划分为水库饮用水水源一级保护区、二级保护区和准保护区，具体范围的划定和调整由市人民政府提出方案，", "报", "自治区人民政府", .approval, .publish, none⟩
theorem rule_1f6e60c8bd0c_4 (e : Evidence) : review check_1f6e60c8bd0c_4 e = .met ↔ inOrder check_1f6e60c8bd0c_4 e :=
  ordered_iff check_1f6e60c8bd0c_4 e
example : tests check_1f6e60c8bd0c_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

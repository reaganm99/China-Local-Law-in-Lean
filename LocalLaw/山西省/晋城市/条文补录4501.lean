import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第八条（节选）　市、县（市、区）人民政府文化和旅游主管部门应当会同发展和改革、规划和自然资源、住房和城乡建设、生态环境、农业农村等有关部门，组织编制民宿发展专项规划，报同级人民政府批准后实施。
报批后单项程序核对
-/
def check_2f93ba61a67d_8 : Rule := ⟨"市、县（市、区）人民政府文化和旅游主管部门应当会同发展和改革、规划和自然资源、住房和城乡建设、生态环境、农业农村等有关部门，组织编制民宿发展专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_2f93ba61a67d_8 (e : Evidence) : review check_2f93ba61a67d_8 e = .met ↔ inOrder check_2f93ba61a67d_8 e :=
  ordered_iff check_2f93ba61a67d_8 e
example : tests check_2f93ba61a67d_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《晋城市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf2c2868611c1
原文节选
第十二条（节选）　市、县（市、区）人民政府住房和城乡建设主管部门应当会同发展和改革、规划和自然资源、水行政、生态环境等部门以及园林等机构，根据海绵城市专项规划，制定海绵城市建设年度计划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_018d9e7c0ba6_12 : Rule := ⟨"市、县（市、区）人民政府住房和城乡建设主管部门应当会同发展和改革、规划和自然资源、水行政、生态环境等部门以及园林等机构，根据海绵城市专项规划，制定海绵城市建设年度计划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_018d9e7c0ba6_12 (e : Evidence) : review check_018d9e7c0ba6_12 e = .met ↔ inOrder check_018d9e7c0ba6_12 e :=
  ordered_iff check_018d9e7c0ba6_12 e
example : tests check_018d9e7c0ba6_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

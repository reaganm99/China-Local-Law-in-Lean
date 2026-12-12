import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第七条（节选）　市、县级城市管理行政主管部门应当会同自然资源等部门，依据国民经济和社会发展规划、国土空间规划和城市综合交通体系规划，结合城市建设发展和道路交通安全管理的需要，组织编制停车场专项规划，报同级人民政府批准后实施，
报批后单项程序核对
-/
def check_c885bab9d078_7 : Rule := ⟨"市、县级城市管理行政主管部门应当会同自然资源等部门，依据国民经济和社会发展规划、国土空间规划和城市综合交通体系规划，结合城市建设发展和道路交通安全管理的需要，组织编制停车场专项规划，", "报", "同级人民政府", .approval, .implement, none⟩
theorem rule_c885bab9d078_7 (e : Evidence) : review check_c885bab9d078_7 e = .met ↔ inOrder check_c885bab9d078_7 e :=
  ordered_iff check_c885bab9d078_7 e
example : tests check_c885bab9d078_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十一条（节选）　县（市、区）文化和旅游主管部门应当会同住房和城乡建设、自然资源、水利等有关部门，对纳入保护名录的廊桥划定保护范围、建设控制地带、环境协调区，组织有关部门、专家进行论证，报同级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_9abaa1212eef_11 : Rule := ⟨"县（市、区）文化和旅游主管部门应当会同住房和城乡建设、自然资源、水利等有关部门，对纳入保护名录的廊桥划定保护范围、建设控制地带、环境协调区，组织有关部门、专家进行论证，", "报", "同级人民政府", .approval, .publicNotice, none⟩
theorem rule_9abaa1212eef_11 (e : Evidence) : review check_9abaa1212eef_11 e = .met ↔ inOrder check_9abaa1212eef_11 e :=
  ordered_iff check_9abaa1212eef_11 e
example : tests check_9abaa1212eef_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十条（节选）　市、县（区）人民政府市容和环境卫生主管部门应当会同有关部门，根据生态智慧精品城市总体规划，组织编制市容和环境卫生设施建设专项规划，制定城市容貌标准和环境卫生标准，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_758078a36296_10 : Rule := ⟨"市、县（区）人民政府市容和环境卫生主管部门应当会同有关部门，根据生态智慧精品城市总体规划，组织编制市容和环境卫生设施建设专项规划，制定城市容貌标准和环境卫生标准，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_758078a36296_10 (e : Evidence) : review check_758078a36296_10 e = .met ↔ inOrder check_758078a36296_10 e :=
  ordered_iff check_758078a36296_10 e
example : tests check_758078a36296_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第二十六条（节选）　市、县（区）人民政府市容和环境卫生主管部门应当会同自然资源主管部门，编制城市照明专项规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_758078a36296_26 : Rule := ⟨"市、县（区）人民政府市容和环境卫生主管部门应当会同自然资源主管部门，编制城市照明专项规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_758078a36296_26 (e : Evidence) : review check_758078a36296_26 e = .met ↔ inOrder check_758078a36296_26 e :=
  ordered_iff check_758078a36296_26 e
example : tests check_758078a36296_26 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

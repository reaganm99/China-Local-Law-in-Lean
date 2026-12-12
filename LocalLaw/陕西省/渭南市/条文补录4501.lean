import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第八条（节选）　市、县（市、区）体育主管部门应当会同发展和改革、自然资源和规划等部门，组织编制公共体育健身设施布局规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_c77e3f17aa62_8 : Rule := ⟨"市、县（市、区）体育主管部门应当会同发展和改革、自然资源和规划等部门，组织编制公共体育健身设施布局规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_c77e3f17aa62_8 (e : Evidence) : review check_c77e3f17aa62_8 e = .met ↔ inOrder check_c77e3f17aa62_8 e :=
  ordered_iff check_c77e3f17aa62_8 e
example : tests check_c77e3f17aa62_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十八条（节选）　在重点保护区、一般保护区的乡村，由镇人民政府、街道办事处组织编制实用性村庄规划，报县（市）人民政府批准后公布实施。
报批后两项程序核对
-/
def check_0373655375c3_38 : Rule := ⟨"在重点保护区、一般保护区的乡村，由镇人民政府、街道办事处组织编制实用性村庄规划，", "报", "县（市）人民政府", .approval, .publish, some .implement⟩
theorem rule_0373655375c3_38 (e : Evidence) : review check_0373655375c3_38 e = .met ↔ inOrder check_0373655375c3_38 e :=
  ordered_iff check_0373655375c3_38 e
example : tests check_0373655375c3_38 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第四条（节选）　市、县（市、区）市容环境卫生行政主管部门应当会同自然资源和规划、住建、生态环境等有关部门，根据城市总体规划、国家规定的城市容貌标准和城市环境卫生标准，结合本地实际，编制城市市容和环境卫生专业规划、年度建设计划，建设数字化城市市容和环境卫生管理系统，制定城市容貌标准和城市环境卫生标准，报同级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_b8fd2ca845e3_4 : Rule := ⟨"市、县（市、区）市容环境卫生行政主管部门应当会同自然资源和规划、住建、生态环境等有关部门，根据城市总体规划、国家规定的城市容貌标准和城市环境卫生标准，结合本地实际，编制城市市容和环境卫生专业规划、年度建设计划，建设数字化城市市容和环境卫生管理系统，制定城市容貌标准和城市环境卫生标准，", "报", "同级人民政府", .approval, .organize, none⟩
theorem rule_b8fd2ca845e3_4 (e : Evidence) : review check_b8fd2ca845e3_4 e = .met ↔ inOrder check_b8fd2ca845e3_4 e :=
  ordered_iff check_b8fd2ca845e3_4 e
example : tests check_b8fd2ca845e3_4 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

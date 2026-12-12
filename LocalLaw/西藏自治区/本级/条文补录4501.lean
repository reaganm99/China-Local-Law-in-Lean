import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第三十六条（节选）　自治区人民政府林业草原主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年采伐限额，经征求国务院林业草原主管部门意见，报自治区人民政府批准后公布实施，
报批后两项程序核对
-/
def check_e48b5233847f_36 : Rule := ⟨"自治区人民政府林业草原主管部门根据消耗量低于生长量和森林分类经营管理的原则，编制本行政区域的年采伐限额，经征求国务院林业草原主管部门意见，", "报", "自治区人民政府", .approval, .publish, some .implement⟩
theorem rule_e48b5233847f_36 (e : Evidence) : review check_e48b5233847f_36 e = .met ↔ inOrder check_e48b5233847f_36 e :=
  ordered_iff check_e48b5233847f_36 e
example : tests check_e48b5233847f_36 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十九条（节选）　县级以上人民政府负责管理地震工作的部门或者机构应当根据上一级地震监测台网规划，制定本行政区域的地震监测台网规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_c8a4fd7ea7a5_19 : Rule := ⟨"县级以上人民政府负责管理地震工作的部门或者机构应当根据上一级地震监测台网规划，制定本行政区域的地震监测台网规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_c8a4fd7ea7a5_19 (e : Evidence) : review check_c8a4fd7ea7a5_19 e = .met ↔ inOrder check_c8a4fd7ea7a5_19 e :=
  ordered_iff check_c8a4fd7ea7a5_19 e
example : tests check_c8a4fd7ea7a5_19 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十条（节选）　需要在其他建设工程设置强震动监测设施的，由自治区人民政府负责管理地震工作的部门会同有关部门提出布点方案，报自治区人民政府批准后实施。
报批后单项程序核对
-/
def check_c8a4fd7ea7a5_20 : Rule := ⟨"需要在其他建设工程设置强震动监测设施的，由自治区人民政府负责管理地震工作的部门会同有关部门提出布点方案，", "报", "自治区人民政府", .approval, .implement, none⟩
theorem rule_c8a4fd7ea7a5_20 (e : Evidence) : review check_c8a4fd7ea7a5_20 e = .met ↔ inOrder check_c8a4fd7ea7a5_20 e :=
  ordered_iff check_c8a4fd7ea7a5_20 e
example : tests check_c8a4fd7ea7a5_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第十条（节选）　县级以上人民政府水行政主管部门会同同级有关部门编制本行政区域的抗旱规划，报本级人民政府批准后实施，
报批后单项程序核对
-/
def check_cc96109000b4_10 : Rule := ⟨"县级以上人民政府水行政主管部门会同同级有关部门编制本行政区域的抗旱规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_cc96109000b4_10 (e : Evidence) : review check_cc96109000b4_10 e = .met ↔ inOrder check_cc96109000b4_10 e :=
  ordered_iff check_cc96109000b4_10 e
example : tests check_cc96109000b4_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二十二条（节选）　邮政企业在交通不便的边远农牧区每周的营业时间以及投递邮件的频次，由自治区邮政管理机构制定，报国务院邮政管理部门批准后组织实施。
报批后单项程序核对
-/
def check_0d2d1d5d9e34_22 : Rule := ⟨"邮政企业在交通不便的边远农牧区每周的营业时间以及投递邮件的频次，由自治区邮政管理机构制定，", "报", "国务院邮政管理部门", .approval, .organize, none⟩
theorem rule_0d2d1d5d9e34_22 (e : Evidence) : review check_0d2d1d5d9e34_22 e = .met ↔ inOrder check_0d2d1d5d9e34_22 e :=
  ordered_iff check_0d2d1d5d9e34_22 e
example : tests check_0d2d1d5d9e34_22 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

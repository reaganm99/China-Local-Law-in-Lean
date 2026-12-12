import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第十四条（节选）　村民符合下列情形之一，可以以户为单位申请建设住房：（一）因自然灾害、项目建设需要搬迁的；（二）现有住房危旧需要新建或者改建的；（三）已分户且无宅基地的；（四）自愿放弃原宅基地，申请到集中居住区建设住房的；（五）可以申请建设住房的其他情形。
列举情形择一核对
-/
def check_22518f8f11f9_14 : Rule := ⟨"村民符合", "下列情形之一，可以以户为单位申请建设住房",
    "因自然灾害、项目建设需要搬迁的", "现有住房危旧需要新建或者改建的", ["已分户且无宅基地的", "自愿放弃原宅基地，申请到集中居住区建设住房的", "可以申请建设住房的其他情形"], none⟩
theorem rule_22518f8f11f9_14 (e : Evidence) :
    review check_22518f8f11f9_14 e = .triggered ↔ hit check_22518f8f11f9_14 e :=
  hit_iff check_22518f8f11f9_14 e
example : tests check_22518f8f11f9_14 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十九条（节选）　违反本条例规定，有下列情形之一的，对主要负责人、直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未组织编制或者未按照法定程序编制、审批、修改村庄规划的；（二）未按照规定的条件和程序进行规划审批和用地审批的；（三）未按照规定对农村村民住房建设进行定位放线、规划核实等建设管理活动的；（四）对农村村民住房建设违法行为巡查不到位、报告不及时、制止查处不力的；（五）在农村村民住房建设管理工作中有其他玩忽职守、滥用职权、徇私舞弊行为的。
列举情形择一核对
-/
def check_22518f8f11f9_29 : Rule := ⟨"违反本条例规定，有", "下列情形之一的，对主要负责人、直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任",
    "未组织编制或者未按照法定程序编制、审批、修改村庄规划的", "未按照规定的条件和程序进行规划审批和用地审批的", ["未按照规定对农村村民住房建设进行定位放线、规划核实等建设管理活动的", "对农村村民住房建设违法行为巡查不到位、报告不及时、制止查处不力的", "在农村村民住房建设管理工作中有其他玩忽职守、滥用职权、徇私舞弊行为的"], none⟩
theorem rule_22518f8f11f9_29 (e : Evidence) :
    review check_22518f8f11f9_29 e = .triggered ↔ hit check_22518f8f11f9_29 e :=
  hit_iff check_22518f8f11f9_29 e
example : tests check_22518f8f11f9_29 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement

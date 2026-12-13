import LocalLaw.ConsequenceChecks

/- 仅核对条文明确列出的一个法律责任分支。sameMatter 包括本条前文所指的行为、身份、共同条件及本条对其他款项的引用。
只接受同一事项的有权机关认定与处理记录。责任是否成立、是否符合例外，均须另核。
本处不推断任何人违法或犯罪，不从行政处理记录推出刑事责任。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十七条（节选）　有关工作人员有下列行为之一的，由县级以上卫生健康行政部门处以1000元以上5000元以下罚款，并对主管人员和直接责任人，由所在单位或者上级主管部门给予处分；
本项后果与明列前提下的处罚条件及认定核对
-/
def check_b889432c816e_27 : Rule :=
  ⟨"有关工作人员有下列行为之一的", "由县级以上卫生健康行政部门处以1000元以上5000元以下罚款，并对主管人员和直接责任人，由所在单位或者上级主管部门给予处分", .impose⟩
theorem rule_b889432c816e_27 (e : Evidence) :
    inspectCase check_b889432c816e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b889432c816e_27.situation = .yes ∧ e.responseScope check_b889432c816e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b889432c816e_27.branch e = .yes ∧
    e.record check_b889432c816e_27.branch check_b889432c816e_27.response = .yes :=
  documented_iff check_b889432c816e_27 e
example : tests check_b889432c816e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第六十五条（节选）　林业草原主管部门和其他国家机关工作人员有下列行为之一的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_d4ff5d87c899_65 : Rule :=
  ⟨"林业草原主管部门和其他国家机关工作人员有下列行为之一的", "由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d4ff5d87c899_65 (e : Evidence) :
    inspectCase check_d4ff5d87c899_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4ff5d87c899_65.situation = .yes ∧ e.responseScope check_d4ff5d87c899_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4ff5d87c899_65.branch e = .yes ∧
    e.record check_d4ff5d87c899_65.branch check_d4ff5d87c899_65.response = .yes :=
  documented_iff check_d4ff5d87c899_65 e
example : tests check_d4ff5d87c899_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第五十二条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，按照各自过错比例承担赔偿责任。
本项后果与明列前提下的赔偿和致损归属核对
-/
def check_066e86fbdc3a_52 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "按照各自过错比例承担赔偿责任", .compensate⟩
theorem rule_066e86fbdc3a_52 (e : Evidence) :
    inspectCase check_066e86fbdc3a_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_066e86fbdc3a_52.situation = .yes ∧ e.responseScope check_066e86fbdc3a_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_066e86fbdc3a_52.branch e = .yes ∧
    e.record check_066e86fbdc3a_52.branch check_066e86fbdc3a_52.response = .yes :=
  documented_iff check_066e86fbdc3a_52 e
example : tests check_066e86fbdc3a_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第六十六条（节选）　运管机构及其工作人员违反本条例规定，有下列行为之一的，由所在单位或者上级有关部门依法对直接负责的主管人员和其他直接责任人员给予行政处分；
本项后果与明列前提下的处分对象及认定核对
-/
def check_2b44766a6920_66 : Rule :=
  ⟨"运管机构及其工作人员违反本条例规定，有下列行为之一的", "由所在单位或者上级有关部门依法对直接负责的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_2b44766a6920_66 (e : Evidence) :
    inspectCase check_2b44766a6920_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b44766a6920_66.situation = .yes ∧ e.responseScope check_2b44766a6920_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b44766a6920_66.branch e = .yes ∧
    e.record check_2b44766a6920_66.branch check_2b44766a6920_66.response = .yes :=
  documented_iff check_2b44766a6920_66 e
example : tests check_2b44766a6920_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

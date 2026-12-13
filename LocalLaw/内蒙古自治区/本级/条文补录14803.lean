import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十五条（节选）　承担农村牧区扶贫开发工作任务的单位和个人不履行职责的，由旗县级以上人民政府责令限期改正，予以通报批评。
责令事项及前提核对
-/
def check_c79355125bd7_45 : Rule :=
  ⟨"承担农村牧区扶贫开发工作任务的单位和个人不履行职责的", "由旗县级以上人民政府责令限期改正，予以通报批评", .rectify⟩
theorem rule_c79355125bd7_45 (e : Evidence) :
    inspectCase check_c79355125bd7_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c79355125bd7_45.situation = .yes ∧ e.responseScope check_c79355125bd7_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c79355125bd7_45.branch e = .yes ∧
    e.record check_c79355125bd7_45.branch check_c79355125bd7_45.response = .yes :=
  documented_iff check_c79355125bd7_45 e
example : tests check_c79355125bd7_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十七条（节选）　擅自占用、变卖或者毁坏农村牧区扶贫开发项目设施、设备和资产的，由有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_c79355125bd7_47 : Rule :=
  ⟨"擅自占用、变卖或者毁坏农村牧区扶贫开发项目设施、设备和资产的", "由有关部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_c79355125bd7_47 (e : Evidence) :
    inspectCase check_c79355125bd7_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c79355125bd7_47.situation = .yes ∧ e.responseScope check_c79355125bd7_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c79355125bd7_47.branch e = .yes ∧
    e.record check_c79355125bd7_47.branch check_c79355125bd7_47.response = .yes :=
  documented_iff check_c79355125bd7_47 e
example : tests check_c79355125bd7_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十八条（节选）　截留、滞留、侵占、挪用或者骗取财政专项扶贫资金的，由有关部门责令限期改正，对直接负责的主管人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_c79355125bd7_48 : Rule :=
  ⟨"截留、滞留、侵占、挪用或者骗取财政专项扶贫资金的", "由有关部门责令限期改正，对直接负责的主管人员和直接责任人员依法给予处分", .rectify⟩
theorem rule_c79355125bd7_48 (e : Evidence) :
    inspectCase check_c79355125bd7_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c79355125bd7_48.situation = .yes ∧ e.responseScope check_c79355125bd7_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c79355125bd7_48.branch e = .yes ∧
    e.record check_c79355125bd7_48.branch check_c79355125bd7_48.response = .yes :=
  documented_iff check_c79355125bd7_48 e
example : tests check_c79355125bd7_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

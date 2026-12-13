import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第四十七条（节选）　国家机关、公立非营利机构和人民团体工作人员违反本条例的有关规定，由相关部门依法追究责任。
追责前提及认定核对
-/
def check_6021afe05ab6_47 : Rule :=
  ⟨"国家机关、公立非营利机构和人民团体工作人员违反本条例的有关规定", "由相关部门依法追究责任", .liability⟩
theorem rule_6021afe05ab6_47 (e : Evidence) :
    inspectCase check_6021afe05ab6_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6021afe05ab6_47.situation = .yes ∧ e.responseScope check_6021afe05ab6_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6021afe05ab6_47.branch e = .yes ∧
    e.record check_6021afe05ab6_47.branch check_6021afe05ab6_47.response = .yes :=
  documented_iff check_6021afe05ab6_47 e
example : tests check_6021afe05ab6_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第四十一条（节选）　对违反国家财政制度、财务制度，贪污、挪用、克扣、截留、私分上级财政用于民族自治地方经费的，责令限期归还，并依法对直接负责的主管人员和其他直接责任人给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_637354c87c7d_41 : Rule :=
  ⟨"对违反国家财政制度、财务制度，贪污、挪用、克扣、截留、私分上级财政用于民族自治地方经费的", "责令限期归还，并依法对直接负责的主管人员和其他直接责任人给予行政处分", .rectify⟩
theorem rule_637354c87c7d_41 (e : Evidence) :
    inspectCase check_637354c87c7d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_637354c87c7d_41.situation = .yes ∧ e.responseScope check_637354c87c7d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_637354c87c7d_41.branch e = .yes ∧
    e.record check_637354c87c7d_41.branch check_637354c87c7d_41.response = .yes :=
  documented_iff check_637354c87c7d_41 e
example : tests check_637354c87c7d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

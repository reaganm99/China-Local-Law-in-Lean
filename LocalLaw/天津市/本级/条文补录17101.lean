import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五十五条（节选）　施工单位违反本条例规定，发生施工安全事故造成人员死亡，其主要负责人、项目负责人构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_a0e88c5e36be_55 : Rule :=
  ⟨"施工单位违反本条例规定，发生施工安全事故造成人员死亡，其主要负责人、项目负责人构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a0e88c5e36be_55 (e : Evidence) :
    inspectCase check_a0e88c5e36be_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0e88c5e36be_55.situation = .yes ∧ e.responseScope check_a0e88c5e36be_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0e88c5e36be_55.branch e = .yes ∧
    e.record check_a0e88c5e36be_55.branch check_a0e88c5e36be_55.response = .yes :=
  documented_iff check_a0e88c5e36be_55 e
example : tests check_a0e88c5e36be_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第四十五条（节选）　建设、勘察、设计、施工、工程监理单位违反国家规定，降低工程质量标准，造成重大安全事故，构成犯罪的，对直接责任人员依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_300eb0c46c61_45 : Rule :=
  ⟨"建设、勘察、设计、施工、工程监理单位违反国家规定，降低工程质量标准，造成重大安全事故，构成犯罪的", "对直接责任人员依法追究刑事责任", .liability⟩
theorem rule_300eb0c46c61_45 (e : Evidence) :
    inspectCase check_300eb0c46c61_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_300eb0c46c61_45.situation = .yes ∧ e.responseScope check_300eb0c46c61_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_300eb0c46c61_45.branch e = .yes ∧
    e.record check_300eb0c46c61_45.branch check_300eb0c46c61_45.response = .yes :=
  documented_iff check_300eb0c46c61_45 e
example : tests check_300eb0c46c61_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

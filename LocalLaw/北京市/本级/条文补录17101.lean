import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十七条（节选）　违反本条例规定，收集、贮存、运输、利用、处置危险废物，造成重大环境污染事故，构成犯罪的，依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_e7a45bffd17e_47 : Rule :=
  ⟨"违反本条例规定，收集、贮存、运输、利用、处置危险废物，造成重大环境污染事故，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e7a45bffd17e_47 (e : Evidence) :
    inspectCase check_e7a45bffd17e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e7a45bffd17e_47.situation = .yes ∧ e.responseScope check_e7a45bffd17e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e7a45bffd17e_47.branch e = .yes ∧
    e.record check_e7a45bffd17e_47.branch check_e7a45bffd17e_47.response = .yes :=
  documented_iff check_e7a45bffd17e_47 e
example : tests check_e7a45bffd17e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第五十三条（节选）　违反本条例第二十六条第三款规定，阻挠测绘行政主管部门工作人员依法执行公务和测绘人员依法进行测绘，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_c48ba73bd3a9_53 : Rule :=
  ⟨"违反本条例第二十六条第三款规定，阻挠测绘行政主管部门工作人员依法执行公务和测绘人员依法进行测绘，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_c48ba73bd3a9_53 (e : Evidence) :
    inspectCase check_c48ba73bd3a9_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c48ba73bd3a9_53.situation = .yes ∧ e.responseScope check_c48ba73bd3a9_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c48ba73bd3a9_53.branch e = .yes ∧
    e.record check_c48ba73bd3a9_53.branch check_c48ba73bd3a9_53.response = .yes :=
  documented_iff check_c48ba73bd3a9_53 e
example : tests check_c48ba73bd3a9_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十一条（节选）　市、区人民政府和有关部门及其工作人员在院前医疗急救服务工作中存在不履行、违法履行、不当履行职责行为的，按照国家和本市有关规定对直接负责的主管人员和其他直接责任人员给予问责和处分。
明列前提下的处分对象及认定核对
-/
def check_07bdbb0617bb_61 : Rule :=
  ⟨"市、区人民政府和有关部门及其工作人员在院前医疗急救服务工作中存在不履行、违法履行、不当履行职责行为的", "按照国家和本市有关规定对直接负责的主管人员和其他直接责任人员给予问责和处分", .discipline⟩
theorem rule_07bdbb0617bb_61 (e : Evidence) :
    inspectCase check_07bdbb0617bb_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07bdbb0617bb_61.situation = .yes ∧ e.responseScope check_07bdbb0617bb_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07bdbb0617bb_61.branch e = .yes ∧
    e.record check_07bdbb0617bb_61.branch check_07bdbb0617bb_61.response = .yes :=
  documented_iff check_07bdbb0617bb_61 e
example : tests check_07bdbb0617bb_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

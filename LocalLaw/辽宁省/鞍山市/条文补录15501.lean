import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十七条（节选）　公用企业、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_0935029951d5_67 : Rule :=
  ⟨"公用企业、金融机构、政府性融资担保机构、中介机构和行业协会、商会违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，政府有关部门应当将违法情况纳入诚信档案，并依法采取重点监管、信用预警、失信曝光等惩戒措施", .impose⟩
theorem rule_0935029951d5_67 (e : Evidence) :
    inspectCase check_0935029951d5_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0935029951d5_67.situation = .yes ∧ e.responseScope check_0935029951d5_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0935029951d5_67.branch e = .yes ∧
    e.record check_0935029951d5_67.branch check_0935029951d5_67.response = .yes :=
  documented_iff check_0935029951d5_67 e
example : tests check_0935029951d5_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第四十二条（节选）　违反本条例的规定，挪用住房公积金的，由上级主管部门依据管理职权，追回挪用的住房公积金，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_ed219cc9e0fa_42 : Rule :=
  ⟨"违反本条例的规定，挪用住房公积金的", "由上级主管部门依据管理职权，追回挪用的住房公积金，没收违法所得", .impose⟩
theorem rule_ed219cc9e0fa_42 (e : Evidence) :
    inspectCase check_ed219cc9e0fa_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed219cc9e0fa_42.situation = .yes ∧ e.responseScope check_ed219cc9e0fa_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed219cc9e0fa_42.branch e = .yes ∧
    e.record check_ed219cc9e0fa_42.branch check_ed219cc9e0fa_42.response = .yes :=
  documented_iff check_ed219cc9e0fa_42 e
example : tests check_ed219cc9e0fa_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第五十三条（节选）　违反本条例规定，擅自将未经规划条件核实或者经核实不符合规划条件的建设工程投入使用的，在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令暂停使用并限期办理规划核实。
明示条件分句·责令事项及前提核对
-/
def check_57c46b0142f8_53 : Rule :=
  ⟨"违反本条例规定，擅自将未经规划条件核实或者经核实不符合规划条件的建设工程投入使用的", "在本市实行相对集中行政处罚权的区域，由行使相对集中行政处罚权的部门责令暂停使用并限期办理规划核实", .rectify⟩
theorem rule_57c46b0142f8_53 (e : Evidence) :
    inspectCase check_57c46b0142f8_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57c46b0142f8_53.situation = .yes ∧ e.responseScope check_57c46b0142f8_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57c46b0142f8_53.branch e = .yes ∧
    e.record check_57c46b0142f8_53.branch check_57c46b0142f8_53.response = .yes :=
  documented_iff check_57c46b0142f8_53 e
example : tests check_57c46b0142f8_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第三十八条（节选）　违反本条例第二十三条、第二十七条规定的，市容和环境卫生行政主管部门除责令其纠正违法行为，采取补救措施外，并可处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_04c0d6be4552_38 : Rule :=
  ⟨"违反本条例第二十三条、第二十七条规定的", "市容和环境卫生行政主管部门除责令其纠正违法行为，采取补救措施外，并可处以罚款", .impose⟩
theorem rule_04c0d6be4552_38 (e : Evidence) :
    inspectCase check_04c0d6be4552_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_04c0d6be4552_38.situation = .yes ∧ e.responseScope check_04c0d6be4552_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_04c0d6be4552_38.branch e = .yes ∧
    e.record check_04c0d6be4552_38.branch check_04c0d6be4552_38.response = .yes :=
  documented_iff check_04c0d6be4552_38 e
example : tests check_04c0d6be4552_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

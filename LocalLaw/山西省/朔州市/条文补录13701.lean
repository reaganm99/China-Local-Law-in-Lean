import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十三条（节选）　违反本条例规定，市、县（市、区）人民政府物业管理主管部门挪用专项维修资金的，由同级人民政府追回挪用的专项维修资金，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_038f39fadb8d_63 : Rule :=
  ⟨"违反本条例规定，市、县（市、区）人民政府物业管理主管部门挪用专项维修资金的", "由同级人民政府追回挪用的专项维修资金，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_038f39fadb8d_63 (e : Evidence) :
    inspectCase check_038f39fadb8d_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_038f39fadb8d_63.situation = .yes ∧ e.responseScope check_038f39fadb8d_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_038f39fadb8d_63.branch e = .yes ∧
    e.record check_038f39fadb8d_63.branch check_038f39fadb8d_63.response = .yes :=
  documented_iff check_038f39fadb8d_63 e
example : tests check_038f39fadb8d_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十六条（节选）　建房人违反本条例第二十五条规定的，有关部门应当责令改正，处工程价款2%以下的罚款；造成损失的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_32cec86be6e9_26 : Rule :=
  ⟨"建房人违反本条例第二十五条规定的", "有关部门应当责令改正，处工程价款2%以下的罚款", .rectify⟩
theorem rule_32cec86be6e9_26 (e : Evidence) :
    inspectCase check_32cec86be6e9_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_32cec86be6e9_26.situation = .yes ∧ e.responseScope check_32cec86be6e9_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_32cec86be6e9_26.branch e = .yes ∧
    e.record check_32cec86be6e9_26.branch check_32cec86be6e9_26.response = .yes :=
  documented_iff check_32cec86be6e9_26 e
example : tests check_32cec86be6e9_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《石家庄市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506c4087351b
原文节选
第十八条（节选）　依照本条例第十五条、第十七条规定，要求或者建议人大常委会对报送备案的规范性文件进行审查的，其程序按照本条例有关规定办理。
明列前提下的处理依据转引核对
-/
def check_70986d3f0121_18 : Rule :=
  ⟨"依照本条例第十五条、第十七条规定，要求或者建议人大常委会对报送备案的规范性文件进行审查的", "其程序按照本条例有关规定办理", .refer⟩
theorem rule_70986d3f0121_18 (e : Evidence) :
    inspectCase check_70986d3f0121_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_70986d3f0121_18.situation = .yes ∧ e.responseScope check_70986d3f0121_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_70986d3f0121_18.branch e = .yes ∧
    e.record check_70986d3f0121_18.branch check_70986d3f0121_18.response = .yes :=
  documented_iff check_70986d3f0121_18 e
example : tests check_70986d3f0121_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第四十九条（节选）　阻碍、威胁水行政主管部门或者河道管理机构工作人员依法执行职务，构成犯罪的，依法追究刑事责任；
明列前提下的追责前提及认定核对
-/
def check_9f9076951686_49 : Rule :=
  ⟨"阻碍、威胁水行政主管部门或者河道管理机构工作人员依法执行职务，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9f9076951686_49 (e : Evidence) :
    inspectCase check_9f9076951686_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9f9076951686_49.situation = .yes ∧ e.responseScope check_9f9076951686_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9f9076951686_49.branch e = .yes ∧
    e.record check_9f9076951686_49.branch check_9f9076951686_49.response = .yes :=
  documented_iff check_9f9076951686_49 e
example : tests check_9f9076951686_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第四十九条（节选）　违反本条例规定，法律、行政法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_6d08c8f9923f_49 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_6d08c8f9923f_49 (e : Evidence) :
    inspectCase check_6d08c8f9923f_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d08c8f9923f_49.situation = .yes ∧ e.responseScope check_6d08c8f9923f_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d08c8f9923f_49.branch e = .yes ∧
    e.record check_6d08c8f9923f_49.branch check_6d08c8f9923f_49.response = .yes :=
  documented_iff check_6d08c8f9923f_49 e
example : tests check_6d08c8f9923f_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《吉林省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cda497001
原文节选
第三十一条（节选）　县级以上人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中有玩忽职守、滥用职权、徇私舞弊等行为的，依法追究法律责任。
追责前提及认定核对
-/
def check_fbe185460fad_31 : Rule :=
  ⟨"县级以上人民政府文化主管部门和其他有关部门的工作人员在非物质文化遗产保护、保存工作中有玩忽职守、滥用职权、徇私舞弊等行为的", "依法追究法律责任", .liability⟩
theorem rule_fbe185460fad_31 (e : Evidence) :
    inspectCase check_fbe185460fad_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fbe185460fad_31.situation = .yes ∧ e.responseScope check_fbe185460fad_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fbe185460fad_31.branch e = .yes ∧
    e.record check_fbe185460fad_31.branch check_fbe185460fad_31.response = .yes :=
  documented_iff check_fbe185460fad_31 e
example : tests check_fbe185460fad_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第五十条（节选）　保护区管理人员滥用职权、玩忽职守、徇私舞弊，情节轻微，尚未构成犯罪的，由所在单位或者有权机关依法给予处分。
处分对象及认定核对
-/
def check_9c86af92abd7_50 : Rule :=
  ⟨"保护区管理人员滥用职权、玩忽职守、徇私舞弊，情节轻微，尚未构成犯罪的", "由所在单位或者有权机关依法给予处分", .discipline⟩
theorem rule_9c86af92abd7_50 (e : Evidence) :
    inspectCase check_9c86af92abd7_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c86af92abd7_50.situation = .yes ∧ e.responseScope check_9c86af92abd7_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c86af92abd7_50.branch e = .yes ∧
    e.record check_9c86af92abd7_50.branch check_9c86af92abd7_50.response = .yes :=
  documented_iff check_9c86af92abd7_50 e
example : tests check_9c86af92abd7_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

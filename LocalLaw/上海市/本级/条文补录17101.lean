import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第五十五条（节选）　生活无着的流浪、乞讨人员符合救助条件的，其急救医疗救治费用按照国家和本市有关规定执行。
明列前提下的处理依据转引核对
-/
def check_28c4a859cadc_55 : Rule :=
  ⟨"生活无着的流浪、乞讨人员符合救助条件的", "其急救医疗救治费用按照国家和本市有关规定执行", .refer⟩
theorem rule_28c4a859cadc_55 (e : Evidence) :
    inspectCase check_28c4a859cadc_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_28c4a859cadc_55.situation = .yes ∧ e.responseScope check_28c4a859cadc_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_28c4a859cadc_55.branch e = .yes ∧
    e.record check_28c4a859cadc_55.branch check_28c4a859cadc_55.response = .yes :=
  documented_iff check_28c4a859cadc_55 e
example : tests check_28c4a859cadc_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十九条（节选）　丧事承办人应当自知道死者死亡之时起二十四小时内，办理死亡证明手续，并通知殡仪馆接运遗体，但涉及医疗事故死亡的，按照有关规定办理。
明列前提下的处理依据转引核对
-/
def check_39929d89fc2b_19 : Rule :=
  ⟨"丧事承办人应当自知道死者死亡之时起二十四小时内，办理死亡证明手续，并通知殡仪馆接运遗体，但涉及医疗事故死亡的", "按照有关规定办理", .refer⟩
theorem rule_39929d89fc2b_19 (e : Evidence) :
    inspectCase check_39929d89fc2b_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_39929d89fc2b_19.situation = .yes ∧ e.responseScope check_39929d89fc2b_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_39929d89fc2b_19.branch e = .yes ∧
    e.record check_39929d89fc2b_19.branch check_39929d89fc2b_19.response = .yes :=
  documented_iff check_39929d89fc2b_19 e
example : tests check_39929d89fc2b_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十九条（节选）　国家机关和有关单位不依法履行禁毒工作职责的，由同级禁毒委员会或者上级机关、主管部门责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_65323869b786_59 : Rule :=
  ⟨"国家机关和有关单位不依法履行禁毒工作职责的", "由同级禁毒委员会或者上级机关、主管部门责令限期改正", .rectify⟩
theorem rule_65323869b786_59 (e : Evidence) :
    inspectCase check_65323869b786_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65323869b786_59.situation = .yes ∧ e.responseScope check_65323869b786_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65323869b786_59.branch e = .yes ∧
    e.record check_65323869b786_59.branch check_65323869b786_59.response = .yes :=
  documented_iff check_65323869b786_59 e
example : tests check_65323869b786_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十八条（节选）　任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源的，应当依照国家有关规定办理。
明列前提下的处理依据转引核对
-/
def check_9e25e61ea8fc_18 : Rule :=
  ⟨"任何单位和个人向境外提供种质资源，或者与境外机构、个人开展合作研究利用种质资源的", "应当依照国家有关规定办理", .refer⟩
theorem rule_9e25e61ea8fc_18 (e : Evidence) :
    inspectCase check_9e25e61ea8fc_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9e25e61ea8fc_18.situation = .yes ∧ e.responseScope check_9e25e61ea8fc_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9e25e61ea8fc_18.branch e = .yes ∧
    e.record check_9e25e61ea8fc_18.branch check_9e25e61ea8fc_18.response = .yes :=
  documented_iff check_9e25e61ea8fc_18 e
example : tests check_9e25e61ea8fc_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

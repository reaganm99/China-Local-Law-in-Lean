import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《新疆维吾尔自治区关键信息基础设施安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fe39b275648aa
原文节选
第二十二条（节选）　违反本条例规定，应当给予处罚的其他行为，依照有关法律、法规的规定给予处罚；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_379f0cf36cae_22 : Rule :=
  ⟨"违反本条例规定", "应当给予处罚的其他行为，依照有关法律、法规的规定给予处罚", .impose⟩
theorem rule_379f0cf36cae_22 (e : Evidence) :
    inspectCase check_379f0cf36cae_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_379f0cf36cae_22.situation = .yes ∧ e.responseScope check_379f0cf36cae_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_379f0cf36cae_22.branch e = .yes ∧
    e.record check_379f0cf36cae_22.branch check_379f0cf36cae_22.response = .yes :=
  documented_iff check_379f0cf36cae_22 e
example : tests check_379f0cf36cae_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十一条（节选）　开发建设活动造成卡山自然保护区自然资源和生态环境破坏的，按照谁破坏、谁修复，谁受益、谁补偿的原则，实行生态环境损害赔偿、生态保护补偿制度，具体办法由自治区人民政府制定。
赔偿和致损归属核对
-/
def check_0741402ce39f_21 : Rule :=
  ⟨"开发建设活动造成卡山自然保护区自然资源和生态环境破坏的", "按照谁破坏、谁修复，谁受益、谁补偿的原则，实行生态环境损害赔偿、生态保护补偿制度，具体办法由自治区人民政府制定", .compensate⟩
theorem rule_0741402ce39f_21 (e : Evidence) :
    inspectCase check_0741402ce39f_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0741402ce39f_21.situation = .yes ∧ e.responseScope check_0741402ce39f_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0741402ce39f_21.branch e = .yes ∧
    e.record check_0741402ce39f_21.branch check_0741402ce39f_21.response = .yes :=
  documented_iff check_0741402ce39f_21 e
example : tests check_0741402ce39f_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十九条（节选）　自治区人民政府林业草原等部门、卡山自然保护区所在地的人民政府（行政公署）及其有关部门、卡山自然保护区管理机构工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0741402ce39f_29 : Rule :=
  ⟨"自治区人民政府林业草原等部门、卡山自然保护区所在地的人民政府（行政公署）及其有关部门、卡山自然保护区管理机构工作人员滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_0741402ce39f_29 (e : Evidence) :
    inspectCase check_0741402ce39f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0741402ce39f_29.situation = .yes ∧ e.responseScope check_0741402ce39f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0741402ce39f_29.branch e = .yes ∧
    e.record check_0741402ce39f_29.branch check_0741402ce39f_29.response = .yes :=
  documented_iff check_0741402ce39f_29 e
example : tests check_0741402ce39f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第七十九条（节选）　各级人民政府及有关部门工作人员滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_a2e0db76f97d_79 : Rule :=
  ⟨"各级人民政府及有关部门工作人员滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_a2e0db76f97d_79 (e : Evidence) :
    inspectCase check_a2e0db76f97d_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_79.situation = .yes ∧ e.responseScope check_a2e0db76f97d_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_79.branch e = .yes ∧
    e.record check_a2e0db76f97d_79.branch check_a2e0db76f97d_79.response = .yes :=
  documented_iff check_a2e0db76f97d_79 e
example : tests check_a2e0db76f97d_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第八十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_a2e0db76f97d_80 : Rule :=
  ⟨"违反本条例规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_a2e0db76f97d_80 (e : Evidence) :
    inspectCase check_a2e0db76f97d_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2e0db76f97d_80.situation = .yes ∧ e.responseScope check_a2e0db76f97d_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2e0db76f97d_80.branch e = .yes ∧
    e.record check_a2e0db76f97d_80.branch check_a2e0db76f97d_80.response = .yes :=
  documented_iff check_a2e0db76f97d_80 e
example : tests check_a2e0db76f97d_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

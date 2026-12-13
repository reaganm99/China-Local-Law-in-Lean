import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第十七条（节选）　违反本条例规定，机关、人民团体、国有企业事业单位及其工作人员违反公务活动用餐管理规定，在公务接待、培训、会议等活动中造成餐饮浪费的，依法追究相关人员责任。
追责前提及认定核对
-/
def check_771c1fab33d0_17 : Rule :=
  ⟨"违反本条例规定，机关、人民团体、国有企业事业单位及其工作人员违反公务活动用餐管理规定，在公务接待、培训、会议等活动中造成餐饮浪费的", "依法追究相关人员责任", .liability⟩
theorem rule_771c1fab33d0_17 (e : Evidence) :
    inspectCase check_771c1fab33d0_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_771c1fab33d0_17.situation = .yes ∧ e.responseScope check_771c1fab33d0_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_771c1fab33d0_17.branch e = .yes ∧
    e.record check_771c1fab33d0_17.branch check_771c1fab33d0_17.response = .yes :=
  documented_iff check_771c1fab33d0_17 e
example : tests check_771c1fab33d0_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第三十条（节选）　违反本条例第十二条和第十五条规定，养犬人未按照规定办理养犬登记或者延续登记擅自养犬的，由城市管理行政执法部门暂扣犬只，责令限期办理养犬登记手续；逾期未办理的，没收犬只，并处一千元罚款。
责令事项及前提核对
-/
def check_811d9e33df94_30 : Rule :=
  ⟨"违反本条例第十二条和第十五条规定，养犬人未按照规定办理养犬登记或者延续登记擅自养犬的", "由城市管理行政执法部门暂扣犬只，责令限期办理养犬登记手续", .rectify⟩
theorem rule_811d9e33df94_30 (e : Evidence) :
    inspectCase check_811d9e33df94_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_811d9e33df94_30.situation = .yes ∧ e.responseScope check_811d9e33df94_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_811d9e33df94_30.branch e = .yes ∧
    e.record check_811d9e33df94_30.branch check_811d9e33df94_30.response = .yes :=
  documented_iff check_811d9e33df94_30 e
example : tests check_811d9e33df94_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第二十九条（节选）　违反国家规定和本条例规定造成草原生态环境损害的，依法承担生态环境损害赔偿责任。
赔偿和致损归属核对
-/
def check_d2b66277f2e8_29 : Rule :=
  ⟨"违反国家规定和本条例规定造成草原生态环境损害的", "依法承担生态环境损害赔偿责任", .compensate⟩
theorem rule_d2b66277f2e8_29 (e : Evidence) :
    inspectCase check_d2b66277f2e8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2b66277f2e8_29.situation = .yes ∧ e.responseScope check_d2b66277f2e8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2b66277f2e8_29.branch e = .yes ∧
    e.record check_d2b66277f2e8_29.branch check_d2b66277f2e8_29.response = .yes :=
  documented_iff check_d2b66277f2e8_29 e
example : tests check_d2b66277f2e8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement

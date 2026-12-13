import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十九条（节选）　违反本条例第十七条、第十九条第二款规定，养犬人未办理犬只准养登记的，由公安机关责令限期改正，对养犬个人处每只五百元罚款，对养犬单位处每只二千元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_771c48d5516c_39 : Rule :=
  ⟨"违反本条例第十七条、第十九条第二款规定，养犬人未办理犬只准养登记的", "由公安机关责令限期改正，对养犬个人处每只五百元罚款，对养犬单位处每只二千元罚款", .impose⟩
theorem rule_771c48d5516c_39 (e : Evidence) :
    inspectCase check_771c48d5516c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_771c48d5516c_39.situation = .yes ∧ e.responseScope check_771c48d5516c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_771c48d5516c_39.branch e = .yes ∧
    e.record check_771c48d5516c_39.branch check_771c48d5516c_39.response = .yes :=
  documented_iff check_771c48d5516c_39 e
example : tests check_771c48d5516c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第三十六条（节选）　违反本条例第二十六条第二款规定，未按规定定期对大型户外广告设施进行安全检测，或者未按规定提交安全检测报告的，由综合行政执法部门责令限期改正，处二千元以上二万元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_ac2e5769b9c7_36 : Rule :=
  ⟨"违反本条例第二十六条第二款规定，未按规定定期对大型户外广告设施进行安全检测，或者未按规定提交安全检测报告的", "由综合行政执法部门责令限期改正，处二千元以上二万元以下罚款", .impose⟩
theorem rule_ac2e5769b9c7_36 (e : Evidence) :
    inspectCase check_ac2e5769b9c7_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac2e5769b9c7_36.situation = .yes ∧ e.responseScope check_ac2e5769b9c7_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac2e5769b9c7_36.branch e = .yes ∧
    e.record check_ac2e5769b9c7_36.branch check_ac2e5769b9c7_36.response = .yes :=
  documented_iff check_ac2e5769b9c7_36 e
example : tests check_ac2e5769b9c7_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三十八条（节选）　违反本条例第十一条第三项规定，机动车行驶过程中驾驶人向车外抛掷物品的，由公安机关交通管理部门处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_93f0a4f444e3_38 : Rule :=
  ⟨"违反本条例第十一条第三项规定，机动车行驶过程中驾驶人向车外抛掷物品的", "由公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_93f0a4f444e3_38 (e : Evidence) :
    inspectCase check_93f0a4f444e3_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_93f0a4f444e3_38.situation = .yes ∧ e.responseScope check_93f0a4f444e3_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_93f0a4f444e3_38.branch e = .yes ∧
    e.record check_93f0a4f444e3_38.branch check_93f0a4f444e3_38.response = .yes :=
  documented_iff check_93f0a4f444e3_38 e
example : tests check_93f0a4f444e3_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

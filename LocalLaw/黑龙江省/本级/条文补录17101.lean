import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十七条（节选）　隐匿、转移、变卖、损毁被产品质量监督部门或者工商行政管理部门查封、扣押的物品的，处被隐匿、转移、变卖、损毁物品货值金额1倍以上3倍以下的罚款；
明列前提下的处罚条件及认定核对
-/
def check_d5e72f3df432_37 : Rule :=
  ⟨"隐匿、转移、变卖、损毁被产品质量监督部门或者工商行政管理部门查封、扣押的物品的", "处被隐匿、转移、变卖、损毁物品货值金额1倍以上3倍以下的罚款", .impose⟩
theorem rule_d5e72f3df432_37 (e : Evidence) :
    inspectCase check_d5e72f3df432_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d5e72f3df432_37.situation = .yes ∧ e.responseScope check_d5e72f3df432_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d5e72f3df432_37.branch e = .yes ∧
    e.record check_d5e72f3df432_37.branch check_d5e72f3df432_37.response = .yes :=
  documented_iff check_d5e72f3df432_37 e
example : tests check_d5e72f3df432_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第五十条（节选）　婚姻登记机关的工作人员，在办理结婚登记时，未查验当事人的婚前医学检查证明而给予登记的，由其所在单位或者有关主管部门给予行政处分。
明列前提下的处分对象及认定核对
-/
def check_2faecfb8e650_50 : Rule :=
  ⟨"婚姻登记机关的工作人员，在办理结婚登记时，未查验当事人的婚前医学检查证明而给予登记的", "由其所在单位或者有关主管部门给予行政处分", .discipline⟩
theorem rule_2faecfb8e650_50 (e : Evidence) :
    inspectCase check_2faecfb8e650_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2faecfb8e650_50.situation = .yes ∧ e.responseScope check_2faecfb8e650_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2faecfb8e650_50.branch e = .yes ∧
    e.record check_2faecfb8e650_50.branch check_2faecfb8e650_50.response = .yes :=
  documented_iff check_2faecfb8e650_50 e
example : tests check_2faecfb8e650_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第四十一条（节选）　违反本条例规定，开展漂流、湿地游等活动的经营单位未设置相应的水上安全设施并配备专业搜救队伍和必要的安全设备的，由海事管理机构责令限期改正；
明列前提下的责令事项及前提核对
-/
def check_918676760e8d_41 : Rule :=
  ⟨"违反本条例规定，开展漂流、湿地游等活动的经营单位未设置相应的水上安全设施并配备专业搜救队伍和必要的安全设备的", "由海事管理机构责令限期改正", .rectify⟩
theorem rule_918676760e8d_41 (e : Evidence) :
    inspectCase check_918676760e8d_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_918676760e8d_41.situation = .yes ∧ e.responseScope check_918676760e8d_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_918676760e8d_41.branch e = .yes ∧
    e.record check_918676760e8d_41.branch check_918676760e8d_41.response = .yes :=
  documented_iff check_918676760e8d_41 e
example : tests check_918676760e8d_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第四十九条（节选）　国家机关和有关单位的工作人员在禁毒工作中不依法履行禁毒工作职责、徇私舞弊、玩忽职守的，由同级禁毒委员会或者上级机关、主管部门、监察机关责令改正；
明列前提下的责令事项及前提核对
-/
def check_f2c9fc2b78f2_49 : Rule :=
  ⟨"国家机关和有关单位的工作人员在禁毒工作中不依法履行禁毒工作职责、徇私舞弊、玩忽职守的", "由同级禁毒委员会或者上级机关、主管部门、监察机关责令改正", .rectify⟩
theorem rule_f2c9fc2b78f2_49 (e : Evidence) :
    inspectCase check_f2c9fc2b78f2_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2c9fc2b78f2_49.situation = .yes ∧ e.responseScope check_f2c9fc2b78f2_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2c9fc2b78f2_49.branch e = .yes ∧
    e.record check_f2c9fc2b78f2_49.branch check_f2c9fc2b78f2_49.response = .yes :=
  documented_iff check_f2c9fc2b78f2_49 e
example : tests check_f2c9fc2b78f2_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第一百四十六条（节选）　饮酒后驾驶机动车的，处以二千元罚款。
明列前提下的处罚条件及认定核对
-/
def check_d3f68cd1e21b_146 : Rule :=
  ⟨"饮酒后驾驶机动车的", "处以二千元罚款", .impose⟩
theorem rule_d3f68cd1e21b_146 (e : Evidence) :
    inspectCase check_d3f68cd1e21b_146 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d3f68cd1e21b_146.situation = .yes ∧ e.responseScope check_d3f68cd1e21b_146.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d3f68cd1e21b_146.branch e = .yes ∧
    e.record check_d3f68cd1e21b_146.branch check_d3f68cd1e21b_146.response = .yes :=
  documented_iff check_d3f68cd1e21b_146 e
example : tests check_d3f68cd1e21b_146 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十一条（节选）　人工驯养繁殖需要猎捕的，按照有关法律、法规规定执行。
明列前提下的处理依据转引核对
-/
def check_37a3203e9b91_11 : Rule :=
  ⟨"人工驯养繁殖需要猎捕的", "按照有关法律、法规规定执行", .refer⟩
theorem rule_37a3203e9b91_11 (e : Evidence) :
    inspectCase check_37a3203e9b91_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_37a3203e9b91_11.situation = .yes ∧ e.responseScope check_37a3203e9b91_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_37a3203e9b91_11.branch e = .yes ∧
    e.record check_37a3203e9b91_11.branch check_37a3203e9b91_11.response = .yes :=
  documented_iff check_37a3203e9b91_11 e
example : tests check_37a3203e9b91_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

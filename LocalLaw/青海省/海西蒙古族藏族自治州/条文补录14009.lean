import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_03f029b654ac_39 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_03f029b654ac_39 (e : Evidence) :
    inspectCase check_03f029b654ac_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03f029b654ac_39.situation = .yes ∧ e.responseScope check_03f029b654ac_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03f029b654ac_39.branch e = .yes ∧
    e.record check_03f029b654ac_39.branch check_03f029b654ac_39.response = .yes :=
  documented_iff check_03f029b654ac_39 e
example : tests check_03f029b654ac_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第四十一条（节选）　自治州各级人民政府有关部门及其工作人员，在农牧区人居环境治理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_03f029b654ac_41 : Rule :=
  ⟨"自治州各级人民政府有关部门及其工作人员，在农牧区人居环境治理工作中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_03f029b654ac_41 (e : Evidence) :
    inspectCase check_03f029b654ac_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03f029b654ac_41.situation = .yes ∧ e.responseScope check_03f029b654ac_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03f029b654ac_41.branch e = .yes ∧
    e.record check_03f029b654ac_41.branch check_03f029b654ac_41.response = .yes :=
  documented_iff check_03f029b654ac_41 e
example : tests check_03f029b654ac_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_96408371ba92_18 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_96408371ba92_18 (e : Evidence) :
    inspectCase check_96408371ba92_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96408371ba92_18.situation = .yes ∧ e.responseScope check_96408371ba92_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96408371ba92_18.branch e = .yes ∧
    e.record check_96408371ba92_18.branch check_96408371ba92_18.response = .yes :=
  documented_iff check_96408371ba92_18 e
example : tests check_96408371ba92_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第十九条（节选）　违反本条例第九条第一款规定的，由自治州科学技术主管部门责令停止违法行为，并限期改正；拒不改正的，申请人民法院强制拆除，所需费用由违法者承担，对单位处二万元以上四万元以下罚款，对个人处二百元以上一千元以下罚款；造成损害的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_96408371ba92_19 : Rule :=
  ⟨"违反本条例第九条第一款规定的", "由自治州科学技术主管部门责令停止违法行为，并限期改正", .rectify⟩
theorem rule_96408371ba92_19 (e : Evidence) :
    inspectCase check_96408371ba92_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96408371ba92_19.situation = .yes ∧ e.responseScope check_96408371ba92_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96408371ba92_19.branch e = .yes ∧
    e.record check_96408371ba92_19.branch check_96408371ba92_19.response = .yes :=
  documented_iff check_96408371ba92_19 e
example : tests check_96408371ba92_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第二十条（节选）　违反本条例第十条第二款规定，在暗夜保护核心区内建设对当地天文观测环境产生改变项目的，由项目建设主管部门责令拆除，没收违法所得，并可以处五万元以上十万元以下的罚款；逾期未拆除的，由自治州科学技术主管部门申请人民法院强制拆除，所需费用由违法者承担，处十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_96408371ba92_20 : Rule :=
  ⟨"违反本条例第十条第二款规定，在暗夜保护核心区内建设对当地天文观测环境产生改变项目的", "由项目建设主管部门责令拆除，没收违法所得，并可以处五万元以上十万元以下的罚款", .rectify⟩
theorem rule_96408371ba92_20 (e : Evidence) :
    inspectCase check_96408371ba92_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96408371ba92_20.situation = .yes ∧ e.responseScope check_96408371ba92_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96408371ba92_20.branch e = .yes ∧
    e.record check_96408371ba92_20.branch check_96408371ba92_20.response = .yes :=
  documented_iff check_96408371ba92_20 e
example : tests check_96408371ba92_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州冷湖天文观测环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858513908c11ed
原文节选
第二十一条（节选）　国家机关及其工作人员在冷湖天文观测环境保护中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_96408371ba92_21 : Rule :=
  ⟨"国家机关及其工作人员在冷湖天文观测环境保护中滥用职权、玩忽职守、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_96408371ba92_21 (e : Evidence) :
    inspectCase check_96408371ba92_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_96408371ba92_21.situation = .yes ∧ e.responseScope check_96408371ba92_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_96408371ba92_21.branch e = .yes ∧
    e.record check_96408371ba92_21.branch check_96408371ba92_21.response = .yes :=
  documented_iff check_96408371ba92_21 e
example : tests check_96408371ba92_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第五十八条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_0a398d4df8c8_58 : Rule :=
  ⟨"违反本条例的行为，法律法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_0a398d4df8c8_58 (e : Evidence) :
    inspectCase check_0a398d4df8c8_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a398d4df8c8_58.situation = .yes ∧ e.responseScope check_0a398d4df8c8_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a398d4df8c8_58.branch e = .yes ∧
    e.record check_0a398d4df8c8_58.branch check_0a398d4df8c8_58.response = .yes :=
  documented_iff check_0a398d4df8c8_58 e
example : tests check_0a398d4df8c8_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十四条（节选）　（四）未取得采集证或者未按照采集证的规定采集国家重点保护野生植物的，由野生植物行政主管部门没收所采集的野生植物和违法所得，可以并处违法所得十倍以下的罚款；有采集证的，并可以吊销采集证。
处罚条件及认定核对
-/
def check_7316a843c8e0_14 : Rule :=
  ⟨"（四）未取得采集证或者未按照采集证的规定采集国家重点保护野生植物的", "由野生植物行政主管部门没收所采集的野生植物和违法所得，可以并处违法所得十倍以下的罚款", .impose⟩
theorem rule_7316a843c8e0_14 (e : Evidence) :
    inspectCase check_7316a843c8e0_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7316a843c8e0_14.situation = .yes ∧ e.responseScope check_7316a843c8e0_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7316a843c8e0_14.branch e = .yes ∧
    e.record check_7316a843c8e0_14.branch check_7316a843c8e0_14.response = .yes :=
  documented_iff check_7316a843c8e0_14 e
example : tests check_7316a843c8e0_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海西蒙古族藏族自治州木里矿区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8329a5556dde
原文节选
第十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
处理依据转引核对
-/
def check_7316a843c8e0_16 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已规定法律责任的", "从其规定", .refer⟩
theorem rule_7316a843c8e0_16 (e : Evidence) :
    inspectCase check_7316a843c8e0_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7316a843c8e0_16.situation = .yes ∧ e.responseScope check_7316a843c8e0_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7316a843c8e0_16.branch e = .yes ∧
    e.record check_7316a843c8e0_16.branch check_7316a843c8e0_16.response = .yes :=
  documented_iff check_7316a843c8e0_16 e
example : tests check_7316a843c8e0_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十三条（节选）　未取得服务许可证的单位从事餐厨垃圾收集、运输、处置活动的，由县级以上人民政府餐厨垃圾管理主管部门责令停止违法行为，并处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_bbb4d94bbf9f_23 : Rule :=
  ⟨"未取得服务许可证的单位从事餐厨垃圾收集、运输、处置活动的", "由县级以上人民政府餐厨垃圾管理主管部门责令停止违法行为，并处一万元以上三万元以下罚款", .rectify⟩
theorem rule_bbb4d94bbf9f_23 (e : Evidence) :
    inspectCase check_bbb4d94bbf9f_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbb4d94bbf9f_23.situation = .yes ∧ e.responseScope check_bbb4d94bbf9f_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbb4d94bbf9f_23.branch e = .yes ∧
    e.record check_bbb4d94bbf9f_23.branch check_bbb4d94bbf9f_23.response = .yes :=
  documented_iff check_bbb4d94bbf9f_23 e
example : tests check_bbb4d94bbf9f_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十四条（节选）　餐厨垃圾收集、运输单位未按本条例规定对餐厨垃圾收集、运输专用车辆进行密闭、整洁的，由县级以上人民政府市容环境卫生主管部门责令限期改正，并可处以五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_bbb4d94bbf9f_24 : Rule :=
  ⟨"餐厨垃圾收集、运输单位未按本条例规定对餐厨垃圾收集、运输专用车辆进行密闭、整洁的", "由县级以上人民政府市容环境卫生主管部门责令限期改正，并可处以五千元以上三万元以下罚款", .rectify⟩
theorem rule_bbb4d94bbf9f_24 (e : Evidence) :
    inspectCase check_bbb4d94bbf9f_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbb4d94bbf9f_24.situation = .yes ∧ e.responseScope check_bbb4d94bbf9f_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbb4d94bbf9f_24.branch e = .yes ∧
    e.record check_bbb4d94bbf9f_24.branch check_bbb4d94bbf9f_24.response = .yes :=
  documented_iff check_bbb4d94bbf9f_24 e
example : tests check_bbb4d94bbf9f_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十六条（节选）　餐厨垃圾收集、运输、处置单位擅自停业、歇业的，由县级以上人民政府餐厨垃圾管理主管部门责令改正，对餐厨垃圾收集、运输单位并可处一万元以上三万元以下罚款，对餐厨垃圾处置单位并可处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_bbb4d94bbf9f_26 : Rule :=
  ⟨"餐厨垃圾收集、运输、处置单位擅自停业、歇业的", "由县级以上人民政府餐厨垃圾管理主管部门责令改正，对餐厨垃圾收集、运输单位并可处一万元以上三万元以下罚款，对餐厨垃圾处置单位并可处五万元以上十万元以下罚款", .rectify⟩
theorem rule_bbb4d94bbf9f_26 (e : Evidence) :
    inspectCase check_bbb4d94bbf9f_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbb4d94bbf9f_26.situation = .yes ∧ e.responseScope check_bbb4d94bbf9f_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbb4d94bbf9f_26.branch e = .yes ∧
    e.record check_bbb4d94bbf9f_26.branch check_bbb4d94bbf9f_26.response = .yes :=
  documented_iff check_bbb4d94bbf9f_26 e
example : tests check_bbb4d94bbf9f_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第二十八条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_bbb4d94bbf9f_28 : Rule :=
  ⟨"违反本条例的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_bbb4d94bbf9f_28 (e : Evidence) :
    inspectCase check_bbb4d94bbf9f_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bbb4d94bbf9f_28.situation = .yes ∧ e.responseScope check_bbb4d94bbf9f_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bbb4d94bbf9f_28.branch e = .yes ∧
    e.record check_bbb4d94bbf9f_28.branch check_bbb4d94bbf9f_28.response = .yes :=
  documented_iff check_bbb4d94bbf9f_28 e
example : tests check_bbb4d94bbf9f_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

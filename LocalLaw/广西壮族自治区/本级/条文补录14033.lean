import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第四十条（节选）　河道主管机关工作人员玩忽职守、滥用职权或者徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_43bbf5a33ccd_40 : Rule :=
  ⟨"河道主管机关工作人员玩忽职守、滥用职权或者徇私舞弊的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_43bbf5a33ccd_40 (e : Evidence) :
    inspectCase check_43bbf5a33ccd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43bbf5a33ccd_40.situation = .yes ∧ e.responseScope check_43bbf5a33ccd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43bbf5a33ccd_40.branch e = .yes ∧
    e.record check_43bbf5a33ccd_40.branch check_43bbf5a33ccd_40.response = .yes :=
  documented_iff check_43bbf5a33ccd_40 e
example : tests check_43bbf5a33ccd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第四十一条（节选）　国家法律、行政法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_43bbf5a33ccd_41 : Rule :=
  ⟨"国家法律、行政法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_43bbf5a33ccd_41 (e : Evidence) :
    inspectCase check_43bbf5a33ccd_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43bbf5a33ccd_41.situation = .yes ∧ e.responseScope check_43bbf5a33ccd_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43bbf5a33ccd_41.branch e = .yes ∧
    e.record check_43bbf5a33ccd_41.branch check_43bbf5a33ccd_41.response = .yes :=
  documented_iff check_43bbf5a33ccd_41 e
example : tests check_43bbf5a33ccd_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_ef0837f3a3ad_32 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_ef0837f3a3ad_32 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_32.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_32.branch e = .yes ∧
    e.record check_ef0837f3a3ad_32.branch check_ef0837f3a3ad_32.response = .yes :=
  documented_iff check_ef0837f3a3ad_32 e
example : tests check_ef0837f3a3ad_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十三条（节选）　违反本条例第十四条第二款规定，未依法取得河道采砂许可证擅自在河道采砂的，由县级以上人民政府水行政主管部门责令停止违法行为，扣押违法采砂机具，没收违法所得，并处三万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_ef0837f3a3ad_33 : Rule :=
  ⟨"违反本条例第十四条第二款规定，未依法取得河道采砂许可证擅自在河道采砂的", "由县级以上人民政府水行政主管部门责令停止违法行为，扣押违法采砂机具，没收违法所得，并处三万元以上十万元以下罚款", .rectify⟩
theorem rule_ef0837f3a3ad_33 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_33.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_33.branch e = .yes ∧
    e.record check_ef0837f3a3ad_33.branch check_ef0837f3a3ad_33.response = .yes :=
  documented_iff check_ef0837f3a3ad_33 e
example : tests check_ef0837f3a3ad_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十四条（节选）　违反本条例第二十一条规定，伪造、涂改、倒卖、出租、出借或者以其他形式非法转让河道采砂许可证的，由县级以上人民政府水行政主管部门收缴或者吊销河道采砂许可证，没收违法所得，并处二万元以上十万元以下罚款。
处罚条件及认定核对
-/
def check_ef0837f3a3ad_34 : Rule :=
  ⟨"违反本条例第二十一条规定，伪造、涂改、倒卖、出租、出借或者以其他形式非法转让河道采砂许可证的", "由县级以上人民政府水行政主管部门收缴或者吊销河道采砂许可证，没收违法所得，并处二万元以上十万元以下罚款", .impose⟩
theorem rule_ef0837f3a3ad_34 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_34.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_34.branch e = .yes ∧
    e.record check_ef0837f3a3ad_34.branch check_ef0837f3a3ad_34.response = .yes :=
  documented_iff check_ef0837f3a3ad_34 e
example : tests check_ef0837f3a3ad_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十五条（节选）　违反本条例第二十二条第一款规定，不依法缴纳河道砂石开采权出让费的，由县级以上人民政府水行政主管部门责令限期缴纳。
责令事项及前提核对
-/
def check_ef0837f3a3ad_35 : Rule :=
  ⟨"违反本条例第二十二条第一款规定，不依法缴纳河道砂石开采权出让费的", "由县级以上人民政府水行政主管部门责令限期缴纳", .rectify⟩
theorem rule_ef0837f3a3ad_35 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_35.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_35.branch e = .yes ∧
    e.record check_ef0837f3a3ad_35.branch check_ef0837f3a3ad_35.response = .yes :=
  documented_iff check_ef0837f3a3ad_35 e
example : tests check_ef0837f3a3ad_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第三十八条（节选）　违反本条例第二十四条规定，采砂机具在禁采区滞留，未取得河道采砂许可证的采砂机具在可采区滞留，或者采砂机具在禁采期未按照指定地点停放，擅自离开指定地点的，由县级以上人民政府水行政主管部门责令限期改正，并处五千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_ef0837f3a3ad_38 : Rule :=
  ⟨"违反本条例第二十四条规定，采砂机具在禁采区滞留，未取得河道采砂许可证的采砂机具在可采区滞留，或者采砂机具在禁采期未按照指定地点停放，擅自离开指定地点的", "由县级以上人民政府水行政主管部门责令限期改正，并处五千元以上三万元以下罚款", .rectify⟩
theorem rule_ef0837f3a3ad_38 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_38.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_38.branch e = .yes ∧
    e.record check_ef0837f3a3ad_38.branch check_ef0837f3a3ad_38.response = .yes :=
  documented_iff check_ef0837f3a3ad_38 e
example : tests check_ef0837f3a3ad_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第四十条（节选）　违反本条例第二十九条第一款规定，在河道管理范围内运输没有合法来源证明的砂石的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并处五千元以上五万元以下罚款。
责令事项及前提核对
-/
def check_ef0837f3a3ad_40 : Rule :=
  ⟨"违反本条例第二十九条第一款规定，在河道管理范围内运输没有合法来源证明的砂石的", "由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并处五千元以上五万元以下罚款", .rectify⟩
theorem rule_ef0837f3a3ad_40 (e : Evidence) :
    inspectCase check_ef0837f3a3ad_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef0837f3a3ad_40.situation = .yes ∧ e.responseScope check_ef0837f3a3ad_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef0837f3a3ad_40.branch e = .yes ∧
    e.record check_ef0837f3a3ad_40.branch check_ef0837f3a3ad_40.response = .yes :=
  documented_iff check_ef0837f3a3ad_40 e
example : tests check_ef0837f3a3ad_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十六条（节选）　县级以上人民政府司法行政部门未按照本条例规定履行法治宣传教育工作职责的，由本级人民政府、上级司法行政部门责令限期改正；逾期不改正的，给予通报批评；情节严重的，依法追究负有责任的主管人员和其他直接责任人员的责任。
责令事项及前提核对
-/
def check_577d70d66d58_46 : Rule :=
  ⟨"县级以上人民政府司法行政部门未按照本条例规定履行法治宣传教育工作职责的", "由本级人民政府、上级司法行政部门责令限期改正", .rectify⟩
theorem rule_577d70d66d58_46 (e : Evidence) :
    inspectCase check_577d70d66d58_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_577d70d66d58_46.situation = .yes ∧ e.responseScope check_577d70d66d58_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_577d70d66d58_46.branch e = .yes ∧
    e.record check_577d70d66d58_46.branch check_577d70d66d58_46.response = .yes :=
  documented_iff check_577d70d66d58_46 e
example : tests check_577d70d66d58_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第四十七条（节选）　人民团体、企业事业单位和其他组织未履行本条例规定职责的，由其主管单位责令限期改正；逾期不改正的，给予通报批评；情节严重的，依法追究负有责任的主管人员和其他直接责任人员的责任。
责令事项及前提核对
-/
def check_577d70d66d58_47 : Rule :=
  ⟨"人民团体、企业事业单位和其他组织未履行本条例规定职责的", "由其主管单位责令限期改正", .rectify⟩
theorem rule_577d70d66d58_47 (e : Evidence) :
    inspectCase check_577d70d66d58_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_577d70d66d58_47.situation = .yes ∧ e.responseScope check_577d70d66d58_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_577d70d66d58_47.branch e = .yes ∧
    e.record check_577d70d66d58_47.branch check_577d70d66d58_47.response = .yes :=
  documented_iff check_577d70d66d58_47 e
example : tests check_577d70d66d58_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第三十三条（节选）　海上搜寻救助机构工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管机关依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_2042e8c3318b_33 : Rule :=
  ⟨"海上搜寻救助机构工作人员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管机关依法给予行政处分", .discipline⟩
theorem rule_2042e8c3318b_33 (e : Evidence) :
    inspectCase check_2042e8c3318b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2042e8c3318b_33.situation = .yes ∧ e.responseScope check_2042e8c3318b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2042e8c3318b_33.branch e = .yes ∧
    e.record check_2042e8c3318b_33.branch check_2042e8c3318b_33.response = .yes :=
  documented_iff check_2042e8c3318b_33 e
example : tests check_2042e8c3318b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_ed6d36e39005_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_ed6d36e39005_39 (e : Evidence) :
    inspectCase check_ed6d36e39005_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed6d36e39005_39.situation = .yes ∧ e.responseScope check_ed6d36e39005_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed6d36e39005_39.branch e = .yes ∧
    e.record check_ed6d36e39005_39.branch check_ed6d36e39005_39.response = .yes :=
  documented_iff check_ed6d36e39005_39 e
example : tests check_ed6d36e39005_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第二十六条（节选）　原有排污口排放的污染物超过规定的排放标准的，由沿海县级以上人民政府环境保护行政主管部门依法责令有关单位限期治理；经治理仍不符合要求的,依法责令迁移或者关闭排污口。
责令事项及前提核对
-/
def check_14f0bb271a82_26 : Rule :=
  ⟨"原有排污口排放的污染物超过规定的排放标准的", "由沿海县级以上人民政府环境保护行政主管部门依法责令有关单位限期治理", .rectify⟩
theorem rule_14f0bb271a82_26 (e : Evidence) :
    inspectCase check_14f0bb271a82_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14f0bb271a82_26.situation = .yes ∧ e.responseScope check_14f0bb271a82_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14f0bb271a82_26.branch e = .yes ∧
    e.record check_14f0bb271a82_26.branch check_14f0bb271a82_26.response = .yes :=
  documented_iff check_14f0bb271a82_26 e
example : tests check_14f0bb271a82_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十九条（节选）　违反本条例第二十条规定，在沿海县级以上人民政府划定的区域外采挖砂石的，由沿海县级以上人民政府海洋行政主管部门责令停止采挖活动，没收违法所得，并处一万元以上五万元以下罚款；情节严重的，并处五万元以上十万元以下罚款；情节特别严重的，并处十万元以上二十万元以下罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_14f0bb271a82_39 : Rule :=
  ⟨"违反本条例第二十条规定，在沿海县级以上人民政府划定的区域外采挖砂石的", "由沿海县级以上人民政府海洋行政主管部门责令停止采挖活动，没收违法所得，并处一万元以上五万元以下罚款", .rectify⟩
theorem rule_14f0bb271a82_39 (e : Evidence) :
    inspectCase check_14f0bb271a82_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14f0bb271a82_39.situation = .yes ∧ e.responseScope check_14f0bb271a82_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14f0bb271a82_39.branch e = .yes ∧
    e.record check_14f0bb271a82_39.branch check_14f0bb271a82_39.response = .yes :=
  documented_iff check_14f0bb271a82_39 e
example : tests check_14f0bb271a82_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_14f0bb271a82_44 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_14f0bb271a82_44 (e : Evidence) :
    inspectCase check_14f0bb271a82_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14f0bb271a82_44.situation = .yes ∧ e.responseScope check_14f0bb271a82_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14f0bb271a82_44.branch e = .yes ∧
    e.record check_14f0bb271a82_44.branch check_14f0bb271a82_44.response = .yes :=
  documented_iff check_14f0bb271a82_44 e
example : tests check_14f0bb271a82_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第三十四条（节选）　造成物品变形、损坏、串染色、遗失的，经营者应当退还收取的费用，并根据物品的实际购买价格、物品折旧等因素承担相应的赔偿责任。
赔偿和致损归属核对
-/
def check_806d2f66e240_34 : Rule :=
  ⟨"造成物品变形、损坏、串染色、遗失的", "经营者应当退还收取的费用，并根据物品的实际购买价格、物品折旧等因素承担相应的赔偿责任", .compensate⟩
theorem rule_806d2f66e240_34 (e : Evidence) :
    inspectCase check_806d2f66e240_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_806d2f66e240_34.situation = .yes ∧ e.responseScope check_806d2f66e240_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_806d2f66e240_34.branch e = .yes ∧
    e.record check_806d2f66e240_34.branch check_806d2f66e240_34.response = .yes :=
  documented_iff check_806d2f66e240_34 e
example : tests check_806d2f66e240_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十二条（节选）　经营者违反本条例规定的其他行为，由有关行政部门依照《中华人民共和国消费者权益保护法》等法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_806d2f66e240_62 : Rule :=
  ⟨"经营者违反本条例规定的其他行为", "由有关行政部门依照《中华人民共和国消费者权益保护法》等法律、法规的规定予以处罚", .impose⟩
theorem rule_806d2f66e240_62 (e : Evidence) :
    inspectCase check_806d2f66e240_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_806d2f66e240_62.situation = .yes ∧ e.responseScope check_806d2f66e240_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_806d2f66e240_62.branch e = .yes ∧
    e.record check_806d2f66e240_62.branch check_806d2f66e240_62.response = .yes :=
  documented_iff check_806d2f66e240_62 e
example : tests check_806d2f66e240_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十三条（节选）　经营者违反本条例规定受到行政处罚的，作出行政处罚的行政部门应当将处罚信息记入经营者的信用档案，并通过企业信用信息公示系统向社会公布。
处罚条件及认定核对
-/
def check_806d2f66e240_63 : Rule :=
  ⟨"经营者违反本条例规定受到行政处罚的", "作出行政处罚的行政部门应当将处罚信息记入经营者的信用档案，并通过企业信用信息公示系统向社会公布", .impose⟩
theorem rule_806d2f66e240_63 (e : Evidence) :
    inspectCase check_806d2f66e240_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_806d2f66e240_63.situation = .yes ∧ e.responseScope check_806d2f66e240_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_806d2f66e240_63.branch e = .yes ∧
    e.record check_806d2f66e240_63.branch check_806d2f66e240_63.response = .yes :=
  documented_iff check_806d2f66e240_63 e
example : tests check_806d2f66e240_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第六十四条（节选）　国家机关工作人员在保护消费者合法权益工作中玩忽职守、滥用职权、徇私舞弊或者包庇侵害消费者合法权益的经营者的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_806d2f66e240_64 : Rule :=
  ⟨"国家机关工作人员在保护消费者合法权益工作中玩忽职守、滥用职权、徇私舞弊或者包庇侵害消费者合法权益的经营者的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_806d2f66e240_64 (e : Evidence) :
    inspectCase check_806d2f66e240_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_806d2f66e240_64.situation = .yes ∧ e.responseScope check_806d2f66e240_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_806d2f66e240_64.branch e = .yes ∧
    e.record check_806d2f66e240_64.branch check_806d2f66e240_64.response = .yes :=
  documented_iff check_806d2f66e240_64 e
example : tests check_806d2f66e240_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第十三条（节选）　造成损坏的，应当及时向渔政渔港监督管理机构报告，并承担赔偿责任。
赔偿和致损归属核对
-/
def check_ea0fab5e7bb2_13 : Rule :=
  ⟨"造成损坏的", "应当及时向渔政渔港监督管理机构报告，并承担赔偿责任", .compensate⟩
theorem rule_ea0fab5e7bb2_13 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_13.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_13.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_13.branch check_ea0fab5e7bb2_13.response = .yes :=
  documented_iff check_ea0fab5e7bb2_13 e
example : tests check_ea0fab5e7bb2_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第三十二条（节选）　渔业船舶建造维修经营者擅自承造、改装未经渔业行政主管部门批准建造、改装的渔业船舶的，处船价2倍以下的罚款。
处罚条件及认定核对
-/
def check_ea0fab5e7bb2_32 : Rule :=
  ⟨"渔业船舶建造维修经营者擅自承造、改装未经渔业行政主管部门批准建造、改装的渔业船舶的", "处船价2倍以下的罚款", .impose⟩
theorem rule_ea0fab5e7bb2_32 (e : Evidence) :
    inspectCase check_ea0fab5e7bb2_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea0fab5e7bb2_32.situation = .yes ∧ e.responseScope check_ea0fab5e7bb2_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea0fab5e7bb2_32.branch e = .yes ∧
    e.record check_ea0fab5e7bb2_32.branch check_ea0fab5e7bb2_32.response = .yes :=
  documented_iff check_ea0fab5e7bb2_32 e
example : tests check_ea0fab5e7bb2_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第三十九条（节选）　违反本条例规定的行为，《中华人民共和国港口法》及其他有关法律、法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_e68db408a5d3_39 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国港口法》及其他有关法律、法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_e68db408a5d3_39 (e : Evidence) :
    inspectCase check_e68db408a5d3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e68db408a5d3_39.situation = .yes ∧ e.responseScope check_e68db408a5d3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e68db408a5d3_39.branch e = .yes ∧
    e.record check_e68db408a5d3_39.branch check_e68db408a5d3_39.response = .yes :=
  documented_iff check_e68db408a5d3_39 e
example : tests check_e68db408a5d3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十条（节选）　违反本条例第十五条规定，未经批准擅自改变岸线使用范围和使用功能的，由港口行政管理部门责令限期改正；逾期不改正的，依法注销港口岸线使用许可，对沿海港口岸线使用人可以并处三万元以上五万元以下的罚款，对内河港口岸线使用人可以并处一万元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_e68db408a5d3_40 : Rule :=
  ⟨"违反本条例第十五条规定，未经批准擅自改变岸线使用范围和使用功能的", "由港口行政管理部门责令限期改正", .rectify⟩
theorem rule_e68db408a5d3_40 (e : Evidence) :
    inspectCase check_e68db408a5d3_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e68db408a5d3_40.situation = .yes ∧ e.responseScope check_e68db408a5d3_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e68db408a5d3_40.branch e = .yes ∧
    e.record check_e68db408a5d3_40.branch check_e68db408a5d3_40.response = .yes :=
  documented_iff check_e68db408a5d3_40 e
example : tests check_e68db408a5d3_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十三条（节选）　违反本条例第二十六条第一款规定，未取得港口经营许可从事港口经营的，由港口行政管理部门责令停止违法经营，没收违法所得；违法所得十万元以上的，并处违法所得二倍以上五倍以下罚款；违法所得不足十万元的，处五万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_e68db408a5d3_43 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，未取得港口经营许可从事港口经营的", "由港口行政管理部门责令停止违法经营，没收违法所得", .rectify⟩
theorem rule_e68db408a5d3_43 (e : Evidence) :
    inspectCase check_e68db408a5d3_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e68db408a5d3_43.situation = .yes ∧ e.responseScope check_e68db408a5d3_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e68db408a5d3_43.branch e = .yes ∧
    e.record check_e68db408a5d3_43.branch check_e68db408a5d3_43.response = .yes :=
  documented_iff check_e68db408a5d3_43 e
example : tests check_e68db408a5d3_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区港口条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265e22aaa
原文节选
第四十四条（节选）　违反本条例第三十五条规定，未取得引航资质的机构从事引航服务的，由港口行政管理部门责令其停止违法引航，没收违法所得，可以并处三千元以上三万元以下的罚款。
责令事项及前提核对
-/
def check_e68db408a5d3_44 : Rule :=
  ⟨"违反本条例第三十五条规定，未取得引航资质的机构从事引航服务的", "由港口行政管理部门责令其停止违法引航，没收违法所得，可以并处三千元以上三万元以下的罚款", .rectify⟩
theorem rule_e68db408a5d3_44 (e : Evidence) :
    inspectCase check_e68db408a5d3_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e68db408a5d3_44.situation = .yes ∧ e.responseScope check_e68db408a5d3_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e68db408a5d3_44.branch e = .yes ∧
    e.record check_e68db408a5d3_44.branch check_e68db408a5d3_44.response = .yes :=
  documented_iff check_e68db408a5d3_44 e
example : tests check_e68db408a5d3_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第三十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_36065208b626_37 : Rule :=
  ⟨"违反本条例规定的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_36065208b626_37 (e : Evidence) :
    inspectCase check_36065208b626_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36065208b626_37.situation = .yes ∧ e.responseScope check_36065208b626_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36065208b626_37.branch e = .yes ∧
    e.record check_36065208b626_37.branch check_36065208b626_37.response = .yes :=
  documented_iff check_36065208b626_37 e
example : tests check_36065208b626_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第五十三条（节选）　因开发建设造成漓江流域生态环境破坏的，由县级以上人民政府主管部门按照权限责令限期治理；开发建设单位逾期不治理的，由本级人民政府决定停止开发建设。
责令事项及前提核对
-/
def check_7f50d9566151_53 : Rule :=
  ⟨"因开发建设造成漓江流域生态环境破坏的", "由县级以上人民政府主管部门按照权限责令限期治理", .rectify⟩
theorem rule_7f50d9566151_53 (e : Evidence) :
    inspectCase check_7f50d9566151_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_53.situation = .yes ∧ e.responseScope check_7f50d9566151_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_53.branch e = .yes ∧
    e.record check_7f50d9566151_53.branch check_7f50d9566151_53.response = .yes :=
  documented_iff check_7f50d9566151_53 e
example : tests check_7f50d9566151_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
处理依据转引核对
-/
def check_7f50d9566151_67 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有处罚规定的", "从其规定", .refer⟩
theorem rule_7f50d9566151_67 (e : Evidence) :
    inspectCase check_7f50d9566151_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_67.situation = .yes ∧ e.responseScope check_7f50d9566151_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_67.branch e = .yes ∧
    e.record check_7f50d9566151_67.branch check_7f50d9566151_67.response = .yes :=
  documented_iff check_7f50d9566151_67 e
example : tests check_7f50d9566151_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十八条（节选）　从事漓江流域生态环境保护管理工作的国家工作人员未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的，由主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_7f50d9566151_68 : Rule :=
  ⟨"从事漓江流域生态环境保护管理工作的国家工作人员未依法履行管理职责或者滥用职权、徇私舞弊、玩忽职守的", "由主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .rectify⟩
theorem rule_7f50d9566151_68 (e : Evidence) :
    inspectCase check_7f50d9566151_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_68.situation = .yes ∧ e.responseScope check_7f50d9566151_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_68.branch e = .yes ∧
    e.record check_7f50d9566151_68.branch check_7f50d9566151_68.response = .yes :=
  documented_iff check_7f50d9566151_68 e
example : tests check_7f50d9566151_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第六十九条（节选）　违反本条例第二十一条第一项规定，在源头自然保护区进行砍伐等相关禁止性活动的，由保护区管理机构责令停止违法行为，采取补救措施，没收违法所得；对保护区造成破坏的，可以并处三百元以上一万元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_69 : Rule :=
  ⟨"违反本条例第二十一条第一项规定，在源头自然保护区进行砍伐等相关禁止性活动的", "由保护区管理机构责令停止违法行为，采取补救措施，没收违法所得", .rectify⟩
theorem rule_7f50d9566151_69 (e : Evidence) :
    inspectCase check_7f50d9566151_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_69.situation = .yes ∧ e.responseScope check_7f50d9566151_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_69.branch e = .yes ∧
    e.record check_7f50d9566151_69.branch check_7f50d9566151_69.response = .yes :=
  documented_iff check_7f50d9566151_69 e
example : tests check_7f50d9566151_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十条（节选）　违反本条例第二十六条规定，在禁止范围开垦种植农作物的，由县级以上水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施；按照开垦面积，可以对个人处每平方米二元以下罚款、对单位处每平方米十元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_70 : Rule :=
  ⟨"违反本条例第二十六条规定，在禁止范围开垦种植农作物的", "由县级以上水行政主管部门责令停止违法行为，采取退耕、恢复植被等补救措施", .rectify⟩
theorem rule_7f50d9566151_70 (e : Evidence) :
    inspectCase check_7f50d9566151_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_70.situation = .yes ∧ e.responseScope check_7f50d9566151_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_70.branch e = .yes ∧
    e.record check_7f50d9566151_70.branch check_7f50d9566151_70.response = .yes :=
  documented_iff check_7f50d9566151_70 e
example : tests check_7f50d9566151_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十四条（节选）　违反本条例第三十七条第一款规定，使用地笼、电鱼、炸鱼等破坏渔业资源的方法进行捕捞的，由县级以上渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_7f50d9566151_74 : Rule :=
  ⟨"违反本条例第三十七条第一款规定，使用地笼、电鱼、炸鱼等破坏渔业资源的方法进行捕捞的", "由县级以上渔业行政主管部门没收渔获物和违法所得，并处二千元以上一万元以下罚款", .impose⟩
theorem rule_7f50d9566151_74 (e : Evidence) :
    inspectCase check_7f50d9566151_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_74.situation = .yes ∧ e.responseScope check_7f50d9566151_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_74.branch e = .yes ∧
    e.record check_7f50d9566151_74.branch check_7f50d9566151_74.response = .yes :=
  documented_iff check_7f50d9566151_74 e
example : tests check_7f50d9566151_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十五条（节选）　违反本条例第三十八条规定，生产、销售和在经营中使用一次性发泡餐盒、不可降解塑料袋等物品的，由县级以上产品质量监督或者工商行政管理部门按照管理权限责令停止违法行为，没收物品和违法所得，并处二千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_75 : Rule :=
  ⟨"违反本条例第三十八条规定，生产、销售和在经营中使用一次性发泡餐盒、不可降解塑料袋等物品的", "由县级以上产品质量监督或者工商行政管理部门按照管理权限责令停止违法行为，没收物品和违法所得，并处二千元以上一万元以下罚款", .rectify⟩
theorem rule_7f50d9566151_75 (e : Evidence) :
    inspectCase check_7f50d9566151_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_75.situation = .yes ∧ e.responseScope check_7f50d9566151_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_75.branch e = .yes ∧
    e.record check_7f50d9566151_75.branch check_7f50d9566151_75.response = .yes :=
  documented_iff check_7f50d9566151_75 e
example : tests check_7f50d9566151_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十六条（节选）　违反本条例第三十九条规定，在漓江风景名胜区内从事开山、采石、开矿等破坏地形、地貌、植被和景观活动的，由风景名胜区管理机构责令停止违法行为，采取补救措施，没收违法所得，并处五十万元以上一百万元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_76 : Rule :=
  ⟨"违反本条例第三十九条规定，在漓江风景名胜区内从事开山、采石、开矿等破坏地形、地貌、植被和景观活动的", "由风景名胜区管理机构责令停止违法行为，采取补救措施，没收违法所得，并处五十万元以上一百万元以下罚款", .rectify⟩
theorem rule_7f50d9566151_76 (e : Evidence) :
    inspectCase check_7f50d9566151_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_76.situation = .yes ∧ e.responseScope check_7f50d9566151_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_76.branch e = .yes ∧
    e.record check_7f50d9566151_76.branch check_7f50d9566151_76.response = .yes :=
  documented_iff check_7f50d9566151_76 e
example : tests check_7f50d9566151_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十七条（节选）　违反本条例第四十九条规定，新建、扩建建筑物的，由县级以上住房城乡建设（规划）主管部门或者风景名胜区管理机构按照管理权限责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处二万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_77 : Rule :=
  ⟨"违反本条例第四十九条规定，新建、扩建建筑物的", "由县级以上住房城乡建设（规划）主管部门或者风景名胜区管理机构按照管理权限责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处二万元以上五万元以下罚款", .rectify⟩
theorem rule_7f50d9566151_77 (e : Evidence) :
    inspectCase check_7f50d9566151_77 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_77.situation = .yes ∧ e.responseScope check_7f50d9566151_77.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_77.branch e = .yes ∧
    e.record check_7f50d9566151_77.branch check_7f50d9566151_77.response = .yes :=
  documented_iff check_7f50d9566151_77 e
example : tests check_7f50d9566151_77 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区漓江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e289362177
原文节选
第七十八条（节选）　违反本条例第五十二条规定，在漓江流域生态环境保护范围内进行作业造成污染和破坏的，由县级以上环境保护主管部门责令停止违法行为，采取补救措施，处一千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_7f50d9566151_78 : Rule :=
  ⟨"违反本条例第五十二条规定，在漓江流域生态环境保护范围内进行作业造成污染和破坏的", "由县级以上环境保护主管部门责令停止违法行为，采取补救措施，处一千元以上一万元以下罚款", .rectify⟩
theorem rule_7f50d9566151_78 (e : Evidence) :
    inspectCase check_7f50d9566151_78 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f50d9566151_78.situation = .yes ∧ e.responseScope check_7f50d9566151_78.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f50d9566151_78.branch e = .yes ∧
    e.record check_7f50d9566151_78.branch check_7f50d9566151_78.response = .yes :=
  documented_iff check_7f50d9566151_78 e
example : tests check_7f50d9566151_78 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十七条（节选）　违反本条例第七条规定，非法生产、加工烟草制品的，责令关闭，没收违法所得，处以违法生产的烟草制品总值一倍以上二倍以下的罚款。
责令事项及前提核对
-/
def check_4d61dcf6cbba_37 : Rule :=
  ⟨"违反本条例第七条规定，非法生产、加工烟草制品的", "责令关闭，没收违法所得，处以违法生产的烟草制品总值一倍以上二倍以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_37 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_37.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_37.branch e = .yes ∧
    e.record check_4d61dcf6cbba_37.branch check_4d61dcf6cbba_37.response = .yes :=
  documented_iff check_4d61dcf6cbba_37 e
example : tests check_4d61dcf6cbba_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第三十九条（节选）　违反本条例第十三条规定，将其生产的烟草制品出售给未持有烟草专卖批发企业许可证的烟草公司的，责令停止销售，没收违法所得，可以并处其销售的烟草制品总值20％以上50％以下的罚款。
责令事项及前提核对
-/
def check_4d61dcf6cbba_39 : Rule :=
  ⟨"违反本条例第十三条规定，将其生产的烟草制品出售给未持有烟草专卖批发企业许可证的烟草公司的", "责令停止销售，没收违法所得，可以并处其销售的烟草制品总值20％以上50％以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_39 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_39.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_39.branch e = .yes ∧
    e.record check_4d61dcf6cbba_39.branch check_4d61dcf6cbba_39.response = .yes :=
  documented_iff check_4d61dcf6cbba_39 e
example : tests check_4d61dcf6cbba_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十条（节选）　违反本条例第十四条第一款规定，无烟草专卖批发企业许可证经营烟草制品批发业务的，责令关闭或者停止经营烟草制品批发业务，没收违法所得，并处以其违法批发的烟草制品总值50％以上一倍以下的罚款。
责令事项及前提核对
-/
def check_4d61dcf6cbba_40 : Rule :=
  ⟨"违反本条例第十四条第一款规定，无烟草专卖批发企业许可证经营烟草制品批发业务的", "责令关闭或者停止经营烟草制品批发业务，没收违法所得，并处以其违法批发的烟草制品总值50％以上一倍以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_40 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_40.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_40.branch e = .yes ∧
    e.record check_4d61dcf6cbba_40.branch check_4d61dcf6cbba_40.response = .yes :=
  documented_iff check_4d61dcf6cbba_40 e
example : tests check_4d61dcf6cbba_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十一条（节选）　违反本条例第十五条规定，无烟草专卖零售许可证经营烟草制品零售业务的，责令停止销售，没收违法所得，处以违法经营的烟草制品总值20％以上50％以下的罚款。
责令事项及前提核对
-/
def check_4d61dcf6cbba_41 : Rule :=
  ⟨"违反本条例第十五条规定，无烟草专卖零售许可证经营烟草制品零售业务的", "责令停止销售，没收违法所得，处以违法经营的烟草制品总值20％以上50％以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_41 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_41.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_41.branch e = .yes ∧
    e.record check_4d61dcf6cbba_41.branch check_4d61dcf6cbba_41.response = .yes :=
  documented_iff check_4d61dcf6cbba_41 e
example : tests check_4d61dcf6cbba_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十二条（节选）　违反本条例第十七条规定，将必须出口的烟草制品在本自治区行政区域内销售的，责令改正，没收其烟草制品和违法所得，并处以违法销售的烟草制品总值20％以上50％以下的罚款。
责令事项及前提核对
-/
def check_4d61dcf6cbba_42 : Rule :=
  ⟨"违反本条例第十七条规定，将必须出口的烟草制品在本自治区行政区域内销售的", "责令改正，没收其烟草制品和违法所得，并处以违法销售的烟草制品总值20％以上50％以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_42 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_42.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_42.branch e = .yes ∧
    e.record check_4d61dcf6cbba_42.branch check_4d61dcf6cbba_42.response = .yes :=
  documented_iff check_4d61dcf6cbba_42 e
example : tests check_4d61dcf6cbba_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第四十八条（节选）　违反本条例第二十八条规定，许可证在有效期内变更负责人、经营范围、经营地点未办理变更手续的，责令限期改正，并处以五百元以上一千元以下的罚款；逾期不改正的，吊销其许可证。
责令事项及前提核对
-/
def check_4d61dcf6cbba_48 : Rule :=
  ⟨"违反本条例第二十八条规定，许可证在有效期内变更负责人、经营范围、经营地点未办理变更手续的", "责令限期改正，并处以五百元以上一千元以下的罚款", .rectify⟩
theorem rule_4d61dcf6cbba_48 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_48.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_48.branch e = .yes ∧
    e.record check_4d61dcf6cbba_48.branch check_4d61dcf6cbba_48.response = .yes :=
  documented_iff check_4d61dcf6cbba_48 e
example : tests check_4d61dcf6cbba_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十二条（节选）　违反本条例第三十五条规定，有关执法机关未将其没收的违法烟草专卖品移交自治区烟草拍卖行拍卖或者交由当地烟草公司收购的，责令限期改正；逾期不改正的，可处以罚没的违法烟草专卖品总值20％以上50％以下的罚款；由其主管部门对直接负责的主管人员和其他直接责任人员给予行政处分。
责令事项及前提核对
-/
def check_4d61dcf6cbba_52 : Rule :=
  ⟨"违反本条例第三十五条规定，有关执法机关未将其没收的违法烟草专卖品移交自治区烟草拍卖行拍卖或者交由当地烟草公司收购的", "责令限期改正", .rectify⟩
theorem rule_4d61dcf6cbba_52 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_52.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_52.branch e = .yes ∧
    e.record check_4d61dcf6cbba_52.branch check_4d61dcf6cbba_52.response = .yes :=
  documented_iff check_4d61dcf6cbba_52 e
example : tests check_4d61dcf6cbba_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第五十四条（节选）　烟草专卖行政主管部门及有关执法机关的工作人员违反本条例规定，玩忽职守、徇私舞弊、滥用职权、索贿受贿，未构成犯罪的，给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_4d61dcf6cbba_54 : Rule :=
  ⟨"烟草专卖行政主管部门及有关执法机关的工作人员违反本条例规定，玩忽职守、徇私舞弊、滥用职权、索贿受贿，未构成犯罪的", "给予行政处分", .discipline⟩
theorem rule_4d61dcf6cbba_54 (e : Evidence) :
    inspectCase check_4d61dcf6cbba_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4d61dcf6cbba_54.situation = .yes ∧ e.responseScope check_4d61dcf6cbba_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4d61dcf6cbba_54.branch e = .yes ∧
    e.record check_4d61dcf6cbba_54.branch check_4d61dcf6cbba_54.response = .yes :=
  documented_iff check_4d61dcf6cbba_54 e
example : tests check_4d61dcf6cbba_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_b298f7706940_52 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_b298f7706940_52 (e : Evidence) :
    inspectCase check_b298f7706940_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b298f7706940_52.situation = .yes ∧ e.responseScope check_b298f7706940_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b298f7706940_52.branch e = .yes ∧
    e.record check_b298f7706940_52.branch check_b298f7706940_52.response = .yes :=
  documented_iff check_b298f7706940_52 e
example : tests check_b298f7706940_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_ffdad61ffdf1_57 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_ffdad61ffdf1_57 (e : Evidence) :
    inspectCase check_ffdad61ffdf1_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffdad61ffdf1_57.situation = .yes ∧ e.responseScope check_ffdad61ffdf1_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffdad61ffdf1_57.branch e = .yes ∧
    e.record check_ffdad61ffdf1_57.branch check_ffdad61ffdf1_57.response = .yes :=
  documented_iff check_ffdad61ffdf1_57 e
example : tests check_ffdad61ffdf1_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第五十八条（节选）　违反本条例第四十条第一款和第二款、第四十一条规定，在禁止吸烟场所、区域吸烟，或者公共场所设置吸烟区不符合要求的，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_ffdad61ffdf1_58 : Rule :=
  ⟨"违反本条例第四十条第一款和第二款、第四十一条规定，在禁止吸烟场所、区域吸烟，或者公共场所设置吸烟区不符合要求的", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_ffdad61ffdf1_58 (e : Evidence) :
    inspectCase check_ffdad61ffdf1_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffdad61ffdf1_58.situation = .yes ∧ e.responseScope check_ffdad61ffdf1_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffdad61ffdf1_58.branch e = .yes ∧
    e.record check_ffdad61ffdf1_58.branch check_ffdad61ffdf1_58.response = .yes :=
  documented_iff check_ffdad61ffdf1_58 e
example : tests check_ffdad61ffdf1_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第四十八条（节选）　物业服务人擅自承接未经查验的物业，因房屋质量、物业共用部位、共用设施设备缺陷给业主造成损害的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_d2c63f5fc350_48 : Rule :=
  ⟨"物业服务人擅自承接未经查验的物业，因房屋质量、物业共用部位、共用设施设备缺陷给业主造成损害的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_d2c63f5fc350_48 (e : Evidence) :
    inspectCase check_d2c63f5fc350_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2c63f5fc350_48.situation = .yes ∧ e.responseScope check_d2c63f5fc350_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2c63f5fc350_48.branch e = .yes ∧
    e.record check_d2c63f5fc350_48.branch check_d2c63f5fc350_48.response = .yes :=
  documented_iff check_d2c63f5fc350_48 e
example : tests check_d2c63f5fc350_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第九十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d2c63f5fc350_98 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d2c63f5fc350_98 (e : Evidence) :
    inspectCase check_d2c63f5fc350_98 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2c63f5fc350_98.situation = .yes ∧ e.responseScope check_d2c63f5fc350_98.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2c63f5fc350_98.branch e = .yes ∧
    e.record check_d2c63f5fc350_98.branch check_d2c63f5fc350_98.response = .yes :=
  documented_iff check_d2c63f5fc350_98 e
example : tests check_d2c63f5fc350_98 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零三条（节选）　给业主造成损失的，依法承担赔偿责任；（二）违反第六项规定，未依法终止物业服务合同，擅自停止服务或者退出物业管理区域的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期改正，处五万元以上十万元以下罚款。
赔偿和致损归属核对
-/
def check_d2c63f5fc350_103 : Rule :=
  ⟨"给业主造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d2c63f5fc350_103 (e : Evidence) :
    inspectCase check_d2c63f5fc350_103 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2c63f5fc350_103.situation = .yes ∧ e.responseScope check_d2c63f5fc350_103.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2c63f5fc350_103.branch e = .yes ∧
    e.record check_d2c63f5fc350_103.branch check_d2c63f5fc350_103.response = .yes :=
  documented_iff check_d2c63f5fc350_103 e
example : tests check_d2c63f5fc350_103 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零四条（节选）　违反本条例第七十四条第二款第一项规定，损坏、擅自改变房屋承重结构、主体结构的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令改正，处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_d2c63f5fc350_104 : Rule :=
  ⟨"违反本条例第七十四条第二款第一项规定，损坏、擅自改变房屋承重结构、主体结构的", "由物业所在地的县级以上人民政府住房城乡建设主管部门责令改正，处五万元以上十万元以下罚款", .rectify⟩
theorem rule_d2c63f5fc350_104 (e : Evidence) :
    inspectCase check_d2c63f5fc350_104 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2c63f5fc350_104.situation = .yes ∧ e.responseScope check_d2c63f5fc350_104.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2c63f5fc350_104.branch e = .yes ∧
    e.record check_d2c63f5fc350_104.branch check_d2c63f5fc350_104.response = .yes :=
  documented_iff check_d2c63f5fc350_104 e
example : tests check_d2c63f5fc350_104 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第一百零五条（节选）　违反本条例第八十二条第二款规定，挪用、侵占公共收益的，由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期归还，没收违法所得，并处挪用、侵占金额二倍以下罚款。
责令事项及前提核对
-/
def check_d2c63f5fc350_105 : Rule :=
  ⟨"违反本条例第八十二条第二款规定，挪用、侵占公共收益的", "由物业所在地的县级以上人民政府住房城乡建设主管部门责令限期归还，没收违法所得，并处挪用、侵占金额二倍以下罚款", .rectify⟩
theorem rule_d2c63f5fc350_105 (e : Evidence) :
    inspectCase check_d2c63f5fc350_105 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2c63f5fc350_105.situation = .yes ∧ e.responseScope check_d2c63f5fc350_105.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2c63f5fc350_105.branch e = .yes ∧
    e.record check_d2c63f5fc350_105.branch check_d2c63f5fc350_105.response = .yes :=
  documented_iff check_d2c63f5fc350_105 e
example : tests check_d2c63f5fc350_105 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第二十二条（节选）　违反本条例规定，冒名顶替或者雇用他人献血的，由县级以上人民政府卫生行政部门处以一千元以上五千元以下罚款；情节严重的，处以五千元以上一万元以下罚款。
处罚条件及认定核对
-/
def check_7bc53df7de51_22 : Rule :=
  ⟨"违反本条例规定，冒名顶替或者雇用他人献血的", "由县级以上人民政府卫生行政部门处以一千元以上五千元以下罚款", .impose⟩
theorem rule_7bc53df7de51_22 (e : Evidence) :
    inspectCase check_7bc53df7de51_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7bc53df7de51_22.situation = .yes ∧ e.responseScope check_7bc53df7de51_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7bc53df7de51_22.branch e = .yes ∧
    e.record check_7bc53df7de51_22.branch check_7bc53df7de51_22.response = .yes :=
  documented_iff check_7bc53df7de51_22 e
example : tests check_7bc53df7de51_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十四条（节选）　企业事业单位和其他生产经营者因过错造成突发环境事件，导致他人人身损害、财产损失的，由企业事业单位和其他生产经营者依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_bb557d6e4999_14 : Rule :=
  ⟨"企业事业单位和其他生产经营者因过错造成突发环境事件，导致他人人身损害、财产损失的", "由企业事业单位和其他生产经营者依法承担赔偿责任", .compensate⟩
theorem rule_bb557d6e4999_14 (e : Evidence) :
    inspectCase check_bb557d6e4999_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_14.situation = .yes ∧ e.responseScope check_bb557d6e4999_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_14.branch e = .yes ∧
    e.record check_bb557d6e4999_14.branch check_bb557d6e4999_14.response = .yes :=
  documented_iff check_bb557d6e4999_14 e
example : tests check_bb557d6e4999_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_bb557d6e4999_56 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_bb557d6e4999_56 (e : Evidence) :
    inspectCase check_bb557d6e4999_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_56.situation = .yes ∧ e.responseScope check_bb557d6e4999_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_56.branch e = .yes ∧
    e.record check_bb557d6e4999_56.branch check_bb557d6e4999_56.response = .yes :=
  documented_iff check_bb557d6e4999_56 e
example : tests check_bb557d6e4999_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十七条（节选）　违反本条例第十七条第一款规定，环境监测机构未按照法律规定和环境监测规范从事环境监测活动，造成监测数据失实的，由县级以上人民政府生态环境主管部门责令改正，处二万元以上五万元以下的罚款；环境监测机构弄虚作假，隐瞒、伪造、篡改环境监测数据的，由县级以上人民政府生态环境主管部门处五万元以上十万元以下的罚款，并可对直接负责的主管人员和其他责任人员处二万元以上五万元以下的罚款。
责令事项及前提核对
-/
def check_bb557d6e4999_57 : Rule :=
  ⟨"违反本条例第十七条第一款规定，环境监测机构未按照法律规定和环境监测规范从事环境监测活动，造成监测数据失实的", "由县级以上人民政府生态环境主管部门责令改正，处二万元以上五万元以下的罚款", .rectify⟩
theorem rule_bb557d6e4999_57 (e : Evidence) :
    inspectCase check_bb557d6e4999_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_57.situation = .yes ∧ e.responseScope check_bb557d6e4999_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_57.branch e = .yes ∧
    e.record check_bb557d6e4999_57.branch check_bb557d6e4999_57.response = .yes :=
  documented_iff check_bb557d6e4999_57 e
example : tests check_bb557d6e4999_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第五十九条（节选）　违反本条例第二十九条规定，向岩溶洼地、溶洞、漏斗、天窗、裂隙和地下河排放生产污水的，由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处三十万元以上五十万元以下的罚款；逾期不采取治理措施的，县级以上人民政府生态环境主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
责令事项及前提核对
-/
def check_bb557d6e4999_59 : Rule :=
  ⟨"违反本条例第二十九条规定，向岩溶洼地、溶洞、漏斗、天窗、裂隙和地下河排放生产污水的", "由县级以上人民政府生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处三十万元以上五十万元以下的罚款", .rectify⟩
theorem rule_bb557d6e4999_59 (e : Evidence) :
    inspectCase check_bb557d6e4999_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_59.situation = .yes ∧ e.responseScope check_bb557d6e4999_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_59.branch e = .yes ∧
    e.record check_bb557d6e4999_59.branch check_bb557d6e4999_59.response = .yes :=
  documented_iff check_bb557d6e4999_59 e
example : tests check_bb557d6e4999_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十条（节选）　违反本条例第三十五条第一款第一项规定，在午间和夜间以及县级以上人民政府规定的其他特殊时段内进行产生环境噪声污染的施工作业的，由县级以上人民政府生态环境主管部门责令改正；情节严重的，对单位处五千元以上二万元以下的罚款，对个人处五百元以上二千元以下的罚款。
责令事项及前提核对
-/
def check_bb557d6e4999_60 : Rule :=
  ⟨"违反本条例第三十五条第一款第一项规定，在午间和夜间以及县级以上人民政府规定的其他特殊时段内进行产生环境噪声污染的施工作业的", "由县级以上人民政府生态环境主管部门责令改正", .rectify⟩
theorem rule_bb557d6e4999_60 (e : Evidence) :
    inspectCase check_bb557d6e4999_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_60.situation = .yes ∧ e.responseScope check_bb557d6e4999_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_60.branch e = .yes ∧
    e.record check_bb557d6e4999_60.branch check_bb557d6e4999_60.response = .yes :=
  documented_iff check_bb557d6e4999_60 e
example : tests check_bb557d6e4999_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十一条（节选）　违反本条例第三十六条第一款、第三十八条规定，违法建设产生噪声、振动环境污染的娱乐业经营场所以及产生恶臭污染的生产项目的，由县级以上人民政府生态环境主管部门责令改正，可并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_bb557d6e4999_61 : Rule :=
  ⟨"违反本条例第三十六条第一款、第三十八条规定，违法建设产生噪声、振动环境污染的娱乐业经营场所以及产生恶臭污染的生产项目的", "由县级以上人民政府生态环境主管部门责令改正，可并处一万元以上十万元以下的罚款", .rectify⟩
theorem rule_bb557d6e4999_61 (e : Evidence) :
    inspectCase check_bb557d6e4999_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_61.situation = .yes ∧ e.responseScope check_bb557d6e4999_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_61.branch e = .yes ∧
    e.record check_bb557d6e4999_61.branch check_bb557d6e4999_61.response = .yes :=
  documented_iff check_bb557d6e4999_61 e
example : tests check_bb557d6e4999_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十四条（节选）　违反本条例第四十五条第二款规定，企业事业单位和其他生产经营者未经批准擅自拆除、闲置防治污染设施，依法受到罚款处罚，被责令停止或者限期改正违法行为，拒不停止或者逾期不改正违法行为的，作出处理决定的行政机关可以自责令停止或者改正违法行为的次日起，按照原罚款数额按日连续处罚。
责令事项及前提核对
-/
def check_bb557d6e4999_64 : Rule :=
  ⟨"违反本条例第四十五条第二款规定，企业事业单位和其他生产经营者未经批准擅自拆除、闲置防治污染设施，依法受到罚款处罚，被责令停止或者限期改正违法行为，拒不停止或者逾期不改正违法行为的", "作出处理决定的行政机关可以自责令停止或者改正违法行为的次日起，按照原罚款数额按日连续处罚", .rectify⟩
theorem rule_bb557d6e4999_64 (e : Evidence) :
    inspectCase check_bb557d6e4999_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_64.situation = .yes ∧ e.responseScope check_bb557d6e4999_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_64.branch e = .yes ∧
    e.record check_bb557d6e4999_64.branch check_bb557d6e4999_64.response = .yes :=
  documented_iff check_bb557d6e4999_64 e
example : tests check_bb557d6e4999_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十六条（节选）　违反本条例第五十四条规定，重点排污单位未向社会如实公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况等环境信息的，由县级以上人民政府生态环境主管部门责令公开，处二万元以上十万元以下的罚款，并予以公告。
处罚条件及认定核对
-/
def check_bb557d6e4999_66 : Rule :=
  ⟨"违反本条例第五十四条规定，重点排污单位未向社会如实公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况以及防治污染设施的建设和运行情况等环境信息的", "由县级以上人民政府生态环境主管部门责令公开，处二万元以上十万元以下的罚款，并予以公告", .impose⟩
theorem rule_bb557d6e4999_66 (e : Evidence) :
    inspectCase check_bb557d6e4999_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_66.situation = .yes ∧ e.responseScope check_bb557d6e4999_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_66.branch e = .yes ∧
    e.record check_bb557d6e4999_66.branch check_bb557d6e4999_66.response = .yes :=
  documented_iff check_bb557d6e4999_66 e
example : tests check_bb557d6e4999_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第六十七条（节选）　环境保护监督管理人员和其他负有环境保护监督管理职责的国家工作人员在环境保护工作中滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bb557d6e4999_67 : Rule :=
  ⟨"环境保护监督管理人员和其他负有环境保护监督管理职责的国家工作人员在环境保护工作中滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_bb557d6e4999_67 (e : Evidence) :
    inspectCase check_bb557d6e4999_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb557d6e4999_67.situation = .yes ∧ e.responseScope check_bb557d6e4999_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb557d6e4999_67.branch e = .yes ∧
    e.record check_bb557d6e4999_67.branch check_bb557d6e4999_67.response = .yes :=
  documented_iff check_bb557d6e4999_67 e
example : tests check_bb557d6e4999_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第三十四条（节选）　因阻挠、妨碍行为造成电信设施损毁、通信中断的，应当依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_26eca55bd551_34 : Rule :=
  ⟨"因阻挠、妨碍行为造成电信设施损毁、通信中断的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_26eca55bd551_34 (e : Evidence) :
    inspectCase check_26eca55bd551_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_34.situation = .yes ∧ e.responseScope check_26eca55bd551_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_34.branch e = .yes ∧
    e.record check_26eca55bd551_34.branch check_26eca55bd551_34.response = .yes :=
  documented_iff check_26eca55bd551_34 e
example : tests check_26eca55bd551_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_26eca55bd551_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_26eca55bd551_40 (e : Evidence) :
    inspectCase check_26eca55bd551_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_40.situation = .yes ∧ e.responseScope check_26eca55bd551_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_40.branch e = .yes ∧
    e.record check_26eca55bd551_40.branch check_26eca55bd551_40.response = .yes :=
  documented_iff check_26eca55bd551_40 e
example : tests check_26eca55bd551_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十一条（节选）　违反本条例第十四条第二款规定，电信设施建设单位拒不执行共建共享的，由电信管理机构责令改正；拒不改正的，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_26eca55bd551_41 : Rule :=
  ⟨"违反本条例第十四条第二款规定，电信设施建设单位拒不执行共建共享的", "由电信管理机构责令改正", .rectify⟩
theorem rule_26eca55bd551_41 (e : Evidence) :
    inspectCase check_26eca55bd551_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_41.situation = .yes ∧ e.responseScope check_26eca55bd551_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_41.branch e = .yes ∧
    e.record check_26eca55bd551_41.branch check_26eca55bd551_41.response = .yes :=
  documented_iff check_26eca55bd551_41 e
example : tests check_26eca55bd551_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十二条（节选）　违反本条例第十九条第一款规定，建设架空电信线路的，由电信管理机构责令改正；拒不改正的，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_26eca55bd551_42 : Rule :=
  ⟨"违反本条例第十九条第一款规定，建设架空电信线路的", "由电信管理机构责令改正", .rectify⟩
theorem rule_26eca55bd551_42 (e : Evidence) :
    inspectCase check_26eca55bd551_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_42.situation = .yes ∧ e.responseScope check_26eca55bd551_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_42.branch e = .yes ∧
    e.record check_26eca55bd551_42.branch check_26eca55bd551_42.response = .yes :=
  documented_iff check_26eca55bd551_42 e
example : tests check_26eca55bd551_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十三条（节选）　违反本条例第二十条第一款、第二十一条第一款规定，不按照规定配套建设电信设施的，由电信管理机构责令改正；拒不改正的，处一万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_26eca55bd551_43 : Rule :=
  ⟨"违反本条例第二十条第一款、第二十一条第一款规定，不按照规定配套建设电信设施的", "由电信管理机构责令改正", .rectify⟩
theorem rule_26eca55bd551_43 (e : Evidence) :
    inspectCase check_26eca55bd551_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_43.situation = .yes ∧ e.responseScope check_26eca55bd551_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_43.branch e = .yes ∧
    e.record check_26eca55bd551_43.branch check_26eca55bd551_43.response = .yes :=
  documented_iff check_26eca55bd551_43 e
example : tests check_26eca55bd551_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十四条（节选）　违反本条例第二十三条第一款规定，民用建筑物和市政公用设施的开发者、产权人或者管理者阻碍依法进行的电信设施建设的，由电信管理机构责令改正；拒不改正的，处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_26eca55bd551_44 : Rule :=
  ⟨"违反本条例第二十三条第一款规定，民用建筑物和市政公用设施的开发者、产权人或者管理者阻碍依法进行的电信设施建设的", "由电信管理机构责令改正", .rectify⟩
theorem rule_26eca55bd551_44 (e : Evidence) :
    inspectCase check_26eca55bd551_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_44.situation = .yes ∧ e.responseScope check_26eca55bd551_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_44.branch e = .yes ∧
    e.record check_26eca55bd551_44.branch check_26eca55bd551_44.response = .yes :=
  documented_iff check_26eca55bd551_44 e
example : tests check_26eca55bd551_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十五条（节选）　违反本条例第三十一条第一项至第七项规定，由电信管理机构责令停止违法行为并清理现场或者恢复原状；拒不执行的，对个人处五千元以上一万元以下罚款，对单位处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_26eca55bd551_45 : Rule :=
  ⟨"违反本条例第三十一条第一项至第七项规定", "由电信管理机构责令停止违法行为并清理现场或者恢复原状", .rectify⟩
theorem rule_26eca55bd551_45 (e : Evidence) :
    inspectCase check_26eca55bd551_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_45.situation = .yes ∧ e.responseScope check_26eca55bd551_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_45.branch e = .yes ∧
    e.record check_26eca55bd551_45.branch check_26eca55bd551_45.response = .yes :=
  documented_iff check_26eca55bd551_45 e
example : tests check_26eca55bd551_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016361724dcb2dad
原文节选
第四十六条（节选）　电信管理机构以及其他有关行政管理部门的工作人员在电信设施建设和保护管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_26eca55bd551_46 : Rule :=
  ⟨"电信管理机构以及其他有关行政管理部门的工作人员在电信设施建设和保护管理工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的", "由有关机关依法给予处分", .discipline⟩
theorem rule_26eca55bd551_46 (e : Evidence) :
    inspectCase check_26eca55bd551_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_26eca55bd551_46.situation = .yes ∧ e.responseScope check_26eca55bd551_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_26eca55bd551_46.branch e = .yes ∧
    e.record check_26eca55bd551_46.branch check_26eca55bd551_46.response = .yes :=
  documented_iff check_26eca55bd551_46 e
example : tests check_26eca55bd551_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_aa9480b84d91_40 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_aa9480b84d91_40 (e : Evidence) :
    inspectCase check_aa9480b84d91_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_40.situation = .yes ∧ e.responseScope check_aa9480b84d91_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_40.branch e = .yes ∧
    e.record check_aa9480b84d91_40.branch check_aa9480b84d91_40.response = .yes :=
  documented_iff check_aa9480b84d91_40 e
example : tests check_aa9480b84d91_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十二条（节选）　违反本条例第十四条第二款规定，电梯安装、改造、修理单位将其承揽的安装、改造、修理业务进行分包、转包的，由特种设备安全监督管理部门责令改正，处一万元以上三万元以下罚款。
责令事项及前提核对
-/
def check_aa9480b84d91_42 : Rule :=
  ⟨"违反本条例第十四条第二款规定，电梯安装、改造、修理单位将其承揽的安装、改造、修理业务进行分包、转包的", "由特种设备安全监督管理部门责令改正，处一万元以上三万元以下罚款", .rectify⟩
theorem rule_aa9480b84d91_42 (e : Evidence) :
    inspectCase check_aa9480b84d91_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_42.situation = .yes ∧ e.responseScope check_aa9480b84d91_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_42.branch e = .yes ∧
    e.record check_aa9480b84d91_42.branch check_aa9480b84d91_42.response = .yes :=
  documented_iff check_aa9480b84d91_42 e
example : tests check_aa9480b84d91_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十三条（节选）　违反本条例第十五条规定，电梯制造、安装、改造、修理单位在电梯控制系统中人为设置技术障碍的，由特种设备安全监督管理部门责令改正，处一万元以上五万元以下罚款；造成严重后果的，处五万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_aa9480b84d91_43 : Rule :=
  ⟨"违反本条例第十五条规定，电梯制造、安装、改造、修理单位在电梯控制系统中人为设置技术障碍的", "由特种设备安全监督管理部门责令改正，处一万元以上五万元以下罚款", .rectify⟩
theorem rule_aa9480b84d91_43 (e : Evidence) :
    inspectCase check_aa9480b84d91_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_43.situation = .yes ∧ e.responseScope check_aa9480b84d91_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_43.branch e = .yes ∧
    e.record check_aa9480b84d91_43.branch check_aa9480b84d91_43.response = .yes :=
  documented_iff check_aa9480b84d91_43 e
example : tests check_aa9480b84d91_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十五条（节选）　违反本条例第二十一条第三款规定，电梯使用管理单位变更，原使用管理单位不将电梯安全技术档案完整移交给新的使用管理单位的，由特种设备安全监督管理部门责令限期改正；逾期未改正的，处一万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_aa9480b84d91_45 : Rule :=
  ⟨"违反本条例第二十一条第三款规定，电梯使用管理单位变更，原使用管理单位不将电梯安全技术档案完整移交给新的使用管理单位的", "由特种设备安全监督管理部门责令限期改正", .rectify⟩
theorem rule_aa9480b84d91_45 (e : Evidence) :
    inspectCase check_aa9480b84d91_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_45.situation = .yes ∧ e.responseScope check_aa9480b84d91_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_45.branch e = .yes ∧
    e.record check_aa9480b84d91_45.branch check_aa9480b84d91_45.response = .yes :=
  documented_iff check_aa9480b84d91_45 e
example : tests check_aa9480b84d91_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第四十九条（节选）　违反本条例第二十七条第二款规定，电梯维护保养单位未经使用管理单位书面同意，将维护保养业务分包、转包的，由特种设备安全监督管理部门责令改正，处三千元以上三万元以下罚款。
责令事项及前提核对
-/
def check_aa9480b84d91_49 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，电梯维护保养单位未经使用管理单位书面同意，将维护保养业务分包、转包的", "由特种设备安全监督管理部门责令改正，处三千元以上三万元以下罚款", .rectify⟩
theorem rule_aa9480b84d91_49 (e : Evidence) :
    inspectCase check_aa9480b84d91_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_49.situation = .yes ∧ e.responseScope check_aa9480b84d91_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_49.branch e = .yes ∧
    e.record check_aa9480b84d91_49.branch check_aa9480b84d91_49.response = .yes :=
  documented_iff check_aa9480b84d91_49 e
example : tests check_aa9480b84d91_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第五十条（节选）　违反本条例规定，特种设备安全监督管理部门及其工作人员在电梯安全监督管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_aa9480b84d91_50 : Rule :=
  ⟨"违反本条例规定，特种设备安全监督管理部门及其工作人员在电梯安全监督管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予政务处分", .discipline⟩
theorem rule_aa9480b84d91_50 (e : Evidence) :
    inspectCase check_aa9480b84d91_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa9480b84d91_50.situation = .yes ∧ e.responseScope check_aa9480b84d91_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa9480b84d91_50.branch e = .yes ∧
    e.record check_aa9480b84d91_50.branch check_aa9480b84d91_50.response = .yes :=
  documented_iff check_aa9480b84d91_50 e
example : tests check_aa9480b84d91_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第三十九条（节选）　违反本条例第十八条规定，未取得采矿许可证，擅自开采矿产资源的，由地质矿产主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处二千元以上十万元以下的罚款；对违法开采矿产资源的采矿设备，责令限期拆除；拒不停止开采，造成矿产资源严重破坏，构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_965f39e06827_39 : Rule :=
  ⟨"违反本条例第十八条规定，未取得采矿许可证，擅自开采矿产资源的", "由地质矿产主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处二千元以上十万元以下的罚款", .rectify⟩
theorem rule_965f39e06827_39 (e : Evidence) :
    inspectCase check_965f39e06827_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_39.situation = .yes ∧ e.responseScope check_965f39e06827_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_39.branch e = .yes ∧
    e.record check_965f39e06827_39.branch check_965f39e06827_39.response = .yes :=
  documented_iff check_965f39e06827_39 e
example : tests check_965f39e06827_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十一条（节选）　不按照批准的勘查设计或者矿产资源开发利用方案施工的，由地质矿产主管部门责令限期改正；逾期不改正的，处一千元以上五万元以下的罚款；情节严重的，原发证机关可以吊销勘查许可证或者采矿许可证。
责令事项及前提核对
-/
def check_965f39e06827_41 : Rule :=
  ⟨"不按照批准的勘查设计或者矿产资源开发利用方案施工的", "由地质矿产主管部门责令限期改正", .rectify⟩
theorem rule_965f39e06827_41 (e : Evidence) :
    inspectCase check_965f39e06827_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_41.situation = .yes ∧ e.responseScope check_965f39e06827_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_41.branch e = .yes ∧
    e.record check_965f39e06827_41.branch check_965f39e06827_41.response = .yes :=
  documented_iff check_965f39e06827_41 e
example : tests check_965f39e06827_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十二条（节选）　擅自收购无采矿许可证开采的矿产品，擅自收购和销售国务院、自治区人民政府规定由指定的单位统一收购的矿产品的，由工商行政管理部门没收矿产品和违法所得，可以并处违法所得一倍以下的罚款。
处罚条件及认定核对
-/
def check_965f39e06827_42 : Rule :=
  ⟨"擅自收购无采矿许可证开采的矿产品，擅自收购和销售国务院、自治区人民政府规定由指定的单位统一收购的矿产品的", "由工商行政管理部门没收矿产品和违法所得，可以并处违法所得一倍以下的罚款", .impose⟩
theorem rule_965f39e06827_42 (e : Evidence) :
    inspectCase check_965f39e06827_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_42.situation = .yes ∧ e.responseScope check_965f39e06827_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_42.branch e = .yes ∧
    e.record check_965f39e06827_42.branch check_965f39e06827_42.response = .yes :=
  documented_iff check_965f39e06827_42 e
example : tests check_965f39e06827_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十三条（节选）　勘查、开采矿产资源，造成环境污染、地质环境破坏、资源破坏或者引发地质灾害，未按规定恢复治理的，责令限期恢复治理；情节严重的，吊销勘查许可证、采矿许可证；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_965f39e06827_43 : Rule :=
  ⟨"勘查、开采矿产资源，造成环境污染、地质环境破坏、资源破坏或者引发地质灾害，未按规定恢复治理的", "责令限期恢复治理", .rectify⟩
theorem rule_965f39e06827_43 (e : Evidence) :
    inspectCase check_965f39e06827_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_43.situation = .yes ∧ e.responseScope check_965f39e06827_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_43.branch e = .yes ∧
    e.record check_965f39e06827_43.branch check_965f39e06827_43.response = .yes :=
  documented_iff check_965f39e06827_43 e
example : tests check_965f39e06827_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十五条（节选）　国家法律、行政法规另有处罚规定的，从其规定。
处理依据转引核对
-/
def check_965f39e06827_45 : Rule :=
  ⟨"国家法律、行政法规另有处罚规定的", "从其规定", .refer⟩
theorem rule_965f39e06827_45 (e : Evidence) :
    inspectCase check_965f39e06827_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_45.situation = .yes ∧ e.responseScope check_965f39e06827_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_45.branch e = .yes ∧
    e.record check_965f39e06827_45.branch check_965f39e06827_45.response = .yes :=
  documented_iff check_965f39e06827_45 e
example : tests check_965f39e06827_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第四十六条（节选）　地质矿产主管部门工作人员玩忽职守、滥用职权或者徇私舞弊的，由其所在单位或者有关机关依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_965f39e06827_46 : Rule :=
  ⟨"地质矿产主管部门工作人员玩忽职守、滥用职权或者徇私舞弊的", "由其所在单位或者有关机关依法给予行政处分", .discipline⟩
theorem rule_965f39e06827_46 (e : Evidence) :
    inspectCase check_965f39e06827_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_965f39e06827_46.situation = .yes ∧ e.responseScope check_965f39e06827_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_965f39e06827_46.branch e = .yes ∧
    e.record check_965f39e06827_46.branch check_965f39e06827_46.response = .yes :=
  documented_iff check_965f39e06827_46 e
example : tests check_965f39e06827_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_65ff37285e87_22 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_65ff37285e87_22 (e : Evidence) :
    inspectCase check_65ff37285e87_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_65ff37285e87_22.situation = .yes ∧ e.responseScope check_65ff37285e87_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_65ff37285e87_22.branch e = .yes ∧
    e.record check_65ff37285e87_22.branch check_65ff37285e87_22.response = .yes :=
  documented_iff check_65ff37285e87_22 e
example : tests check_65ff37285e87_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_c7b050c547da_70 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_c7b050c547da_70 (e : Evidence) :
    inspectCase check_c7b050c547da_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7b050c547da_70.situation = .yes ∧ e.responseScope check_c7b050c547da_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7b050c547da_70.branch e = .yes ∧
    e.record check_c7b050c547da_70.branch check_c7b050c547da_70.response = .yes :=
  documented_iff check_c7b050c547da_70 e
example : tests check_c7b050c547da_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十八条（节选）　违反本条例第三十条规定，侵占、截留、克扣、挪用社会科学普及经费和捐赠款物的，由有关部门责令限期归还；对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9bac753f9712_38 : Rule :=
  ⟨"违反本条例第三十条规定，侵占、截留、克扣、挪用社会科学普及经费和捐赠款物的", "由有关部门责令限期归还", .rectify⟩
theorem rule_9bac753f9712_38 (e : Evidence) :
    inspectCase check_9bac753f9712_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bac753f9712_38.situation = .yes ∧ e.responseScope check_9bac753f9712_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bac753f9712_38.branch e = .yes ∧
    e.record check_9bac753f9712_38.branch check_9bac753f9712_38.response = .yes :=
  documented_iff check_9bac753f9712_38 e
example : tests check_9bac753f9712_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十九条（节选）　国家工作人员在社会科学普及工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_9bac753f9712_39 : Rule :=
  ⟨"国家工作人员在社会科学普及工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_9bac753f9712_39 (e : Evidence) :
    inspectCase check_9bac753f9712_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9bac753f9712_39.situation = .yes ∧ e.responseScope check_9bac753f9712_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9bac753f9712_39.branch e = .yes ∧
    e.record check_9bac753f9712_39.branch check_9bac753f9712_39.response = .yes :=
  documented_iff check_9bac753f9712_39 e
example : tests check_9bac753f9712_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十二条（节选）　违反本规定第九条规定，符合法定生育条件且妊娠十四周以上的妇女，擅自施行终止妊娠手术的，由县级人民政府人口和计划生育行政部门给予批评教育，可并处一千元以上三千元以下的罚款。
处罚条件及认定核对
-/
def check_ff5086ee6d4a_22 : Rule :=
  ⟨"违反本规定第九条规定，符合法定生育条件且妊娠十四周以上的妇女，擅自施行终止妊娠手术的", "由县级人民政府人口和计划生育行政部门给予批评教育，可并处一千元以上三千元以下的罚款", .impose⟩
theorem rule_ff5086ee6d4a_22 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_22.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_22.branch e = .yes ∧
    e.record check_ff5086ee6d4a_22.branch check_ff5086ee6d4a_22.response = .yes :=
  documented_iff check_ff5086ee6d4a_22 e
example : tests check_ff5086ee6d4a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第二十九条（节选）　违反本规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ff5086ee6d4a_29 : Rule :=
  ⟨"违反本规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ff5086ee6d4a_29 (e : Evidence) :
    inspectCase check_ff5086ee6d4a_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff5086ee6d4a_29.situation = .yes ∧ e.responseScope check_ff5086ee6d4a_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff5086ee6d4a_29.branch e = .yes ∧
    e.record check_ff5086ee6d4a_29.branch check_ff5086ee6d4a_29.response = .yes :=
  documented_iff check_ff5086ee6d4a_29 e
example : tests check_ff5086ee6d4a_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十六条（节选）　违反本条例第二十四条规定，违法收缴私营企业的企业法人营业执照或者营业执照的，由其行政主管部门责令归还，依法追究直接责任人的行政责任；造成损失的，依法予以赔偿。
追责前提及认定核对
-/
def check_7a9b32ae00ee_26 : Rule :=
  ⟨"违反本条例第二十四条规定，违法收缴私营企业的企业法人营业执照或者营业执照的", "由其行政主管部门责令归还，依法追究直接责任人的行政责任", .liability⟩
theorem rule_7a9b32ae00ee_26 (e : Evidence) :
    inspectCase check_7a9b32ae00ee_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a9b32ae00ee_26.situation = .yes ∧ e.responseScope check_7a9b32ae00ee_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a9b32ae00ee_26.branch e = .yes ∧
    e.record check_7a9b32ae00ee_26.branch check_7a9b32ae00ee_26.response = .yes :=
  documented_iff check_7a9b32ae00ee_26 e
example : tests check_7a9b32ae00ee_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十七条（节选）　县级以上人民政府有关行政主管部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的，依法追究行政责任；给私营企业造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7a9b32ae00ee_27 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的", "依法追究行政责任", .liability⟩
theorem rule_7a9b32ae00ee_27 (e : Evidence) :
    inspectCase check_7a9b32ae00ee_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a9b32ae00ee_27.situation = .yes ∧ e.responseScope check_7a9b32ae00ee_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a9b32ae00ee_27.branch e = .yes ∧
    e.record check_7a9b32ae00ee_27.branch check_7a9b32ae00ee_27.response = .yes :=
  documented_iff check_7a9b32ae00ee_27 e
example : tests check_7a9b32ae00ee_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第二十一条（节选）　科协工作人员，因玩忽职守给国家和社会造成重大损失的，由其所在单位或有关部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_bcadcf823a91_21 : Rule :=
  ⟨"科协工作人员，因玩忽职守给国家和社会造成重大损失的", "由其所在单位或有关部门给予行政处分", .discipline⟩
theorem rule_bcadcf823a91_21 (e : Evidence) :
    inspectCase check_bcadcf823a91_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bcadcf823a91_21.situation = .yes ∧ e.responseScope check_bcadcf823a91_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bcadcf823a91_21.branch e = .yes ∧
    e.record check_bcadcf823a91_21.branch check_bcadcf823a91_21.response = .yes :=
  documented_iff check_bcadcf823a91_21 e
example : tests check_bcadcf823a91_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十四条（节选）　违反本条例第十七条第二款、第十八条第二款、第十九条规定，弄虚作假，骗取优惠待遇的，由有关机关取消其待遇，并依法予以处罚。
处罚条件及认定核对
-/
def check_a2780e125de7_24 : Rule :=
  ⟨"违反本条例第十七条第二款、第十八条第二款、第十九条规定，弄虚作假，骗取优惠待遇的", "由有关机关取消其待遇，并依法予以处罚", .impose⟩
theorem rule_a2780e125de7_24 (e : Evidence) :
    inspectCase check_a2780e125de7_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2780e125de7_24.situation = .yes ∧ e.responseScope check_a2780e125de7_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2780e125de7_24.branch e = .yes ∧
    e.record check_a2780e125de7_24.branch check_a2780e125de7_24.response = .yes :=
  documented_iff check_a2780e125de7_24 e
example : tests check_a2780e125de7_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十五条（节选）　弄虚作假，骗取名誉、荣誉、奖励的，由授奖单位予以撤销，并由有关部门或者所在单位依法给予行政处分。
处分对象及认定核对
-/
def check_a2780e125de7_25 : Rule :=
  ⟨"弄虚作假，骗取名誉、荣誉、奖励的", "由授奖单位予以撤销，并由有关部门或者所在单位依法给予行政处分", .discipline⟩
theorem rule_a2780e125de7_25 (e : Evidence) :
    inspectCase check_a2780e125de7_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a2780e125de7_25.situation = .yes ∧ e.responseScope check_a2780e125de7_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a2780e125de7_25.branch e = .yes ∧
    e.record check_a2780e125de7_25.branch check_a2780e125de7_25.response = .yes :=
  documented_iff check_a2780e125de7_25 e
example : tests check_a2780e125de7_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_54b7a84fb807_87 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_54b7a84fb807_87 (e : Evidence) :
    inspectCase check_54b7a84fb807_87 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_54b7a84fb807_87.situation = .yes ∧ e.responseScope check_54b7a84fb807_87.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_54b7a84fb807_87.branch e = .yes ∧
    e.record check_54b7a84fb807_87.branch check_54b7a84fb807_87.response = .yes :=
  documented_iff check_54b7a84fb807_87 e
example : tests check_54b7a84fb807_87 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_7fee84fa050b_36 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_7fee84fa050b_36 (e : Evidence) :
    inspectCase check_7fee84fa050b_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fee84fa050b_36.situation = .yes ∧ e.responseScope check_7fee84fa050b_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fee84fa050b_36.branch e = .yes ∧
    e.record check_7fee84fa050b_36.branch check_7fee84fa050b_36.response = .yes :=
  documented_iff check_7fee84fa050b_36 e
example : tests check_7fee84fa050b_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_84890e31113d_39 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_84890e31113d_39 (e : Evidence) :
    inspectCase check_84890e31113d_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84890e31113d_39.situation = .yes ∧ e.responseScope check_84890e31113d_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84890e31113d_39.branch e = .yes ∧
    e.record check_84890e31113d_39.branch check_84890e31113d_39.response = .yes :=
  documented_iff check_84890e31113d_39 e
example : tests check_84890e31113d_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_22f85990662f_25 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_22f85990662f_25 (e : Evidence) :
    inspectCase check_22f85990662f_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22f85990662f_25.situation = .yes ∧ e.responseScope check_22f85990662f_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22f85990662f_25.branch e = .yes ∧
    e.record check_22f85990662f_25.branch check_22f85990662f_25.response = .yes :=
  documented_iff check_22f85990662f_25 e
example : tests check_22f85990662f_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十七条（节选）　违反本条例第十八条第三款规定，破坏、擅自移动自然保护地界桩、标识牌或者其他保护设施的，由县级以上人民政府林业主管部门或者自然保护地管理机构责令改正，可以处五百元以上二千元以下罚款；情节严重的，可以处二千元以上五千元以下罚款。
责令事项及前提核对
-/
def check_22f85990662f_27 : Rule :=
  ⟨"违反本条例第十八条第三款规定，破坏、擅自移动自然保护地界桩、标识牌或者其他保护设施的", "由县级以上人民政府林业主管部门或者自然保护地管理机构责令改正，可以处五百元以上二千元以下罚款", .rectify⟩
theorem rule_22f85990662f_27 (e : Evidence) :
    inspectCase check_22f85990662f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22f85990662f_27.situation = .yes ∧ e.responseScope check_22f85990662f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22f85990662f_27.branch e = .yes ∧
    e.record check_22f85990662f_27.branch check_22f85990662f_27.response = .yes :=
  documented_iff check_22f85990662f_27 e
example : tests check_22f85990662f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十八条（节选）　违反本条例第二十一条第一款规定，擅自在自然保护区核心区或者缓冲区采摘红树林果实的，由县级以上人民政府林业主管部门或者自然保护区管理机构责令停止违法行为，没收违法所得，并处一千元以上一万元以下罚款。
责令事项及前提核对
-/
def check_22f85990662f_28 : Rule :=
  ⟨"违反本条例第二十一条第一款规定，擅自在自然保护区核心区或者缓冲区采摘红树林果实的", "由县级以上人民政府林业主管部门或者自然保护区管理机构责令停止违法行为，没收违法所得，并处一千元以上一万元以下罚款", .rectify⟩
theorem rule_22f85990662f_28 (e : Evidence) :
    inspectCase check_22f85990662f_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22f85990662f_28.situation = .yes ∧ e.responseScope check_22f85990662f_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22f85990662f_28.branch e = .yes ∧
    e.record check_22f85990662f_28.branch check_22f85990662f_28.response = .yes :=
  documented_iff check_22f85990662f_28 e
example : tests check_22f85990662f_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第二十九条（节选）　违反本条例第二十二条第二款规定，未经批准采伐、采挖、移植红树林的，由县级以上人民政府林业主管部门没收违法所得，责令限期在原地或者异地补种成活被采伐、采挖、移植株数二倍以上三倍以下的红树林树木，并处采伐、采挖、移植树木价值五倍以上十倍以下罚款；无法确定采伐、采挖、移植株数的，按照采伐、采挖、移植的面积与相同区域同类树种生长密度计算株数。
责令事项及前提核对
-/
def check_22f85990662f_29 : Rule :=
  ⟨"违反本条例第二十二条第二款规定，未经批准采伐、采挖、移植红树林的", "由县级以上人民政府林业主管部门没收违法所得，责令限期在原地或者异地补种成活被采伐、采挖、移植株数二倍以上三倍以下的红树林树木，并处采伐、采挖、移植树木价值五倍以上十倍以下罚款", .rectify⟩
theorem rule_22f85990662f_29 (e : Evidence) :
    inspectCase check_22f85990662f_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22f85990662f_29.situation = .yes ∧ e.responseScope check_22f85990662f_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22f85990662f_29.branch e = .yes ∧
    e.record check_22f85990662f_29.branch check_22f85990662f_29.response = .yes :=
  documented_iff check_22f85990662f_29 e
example : tests check_22f85990662f_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十六条（节选）　从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊的，视情节给予处分。
明列前提下的处分对象及认定核对
-/
def check_aa7ebbb6ff91_26 : Rule :=
  ⟨"从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊的", "视情节给予处分", .discipline⟩
theorem rule_aa7ebbb6ff91_26 (e : Evidence) :
    inspectCase check_aa7ebbb6ff91_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aa7ebbb6ff91_26.situation = .yes ∧ e.responseScope check_aa7ebbb6ff91_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aa7ebbb6ff91_26.branch e = .yes ∧
    e.record check_aa7ebbb6ff91_26.branch check_aa7ebbb6ff91_26.response = .yes :=
  documented_iff check_aa7ebbb6ff91_26 e
example : tests check_aa7ebbb6ff91_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十九条（节选）　依照《中华人民共和国城乡规划法》及本条例规定应当给予行政处罚，而有关城乡规划主管部门不给予行政处罚的，上级人民政府城乡规划主管部门有权责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚。
明列前提下的处罚条件及认定核对
-/
def check_92bb440979f4_49 : Rule :=
  ⟨"依照《中华人民共和国城乡规划法》及本条例规定应当给予行政处罚，而有关城乡规划主管部门不给予行政处罚的", "上级人民政府城乡规划主管部门有权责令其作出行政处罚决定或者建议有关人民政府责令其给予行政处罚", .impose⟩
theorem rule_92bb440979f4_49 (e : Evidence) :
    inspectCase check_92bb440979f4_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92bb440979f4_49.situation = .yes ∧ e.responseScope check_92bb440979f4_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92bb440979f4_49.branch e = .yes ∧
    e.record check_92bb440979f4_49.branch check_92bb440979f4_49.response = .yes :=
  documented_iff check_92bb440979f4_49 e
example : tests check_92bb440979f4_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第七十一条（节选）　行政机关工作人员在建设工程监督管理工作中有徇私舞弊、泄露秘密、索贿受贿、滥用职权或者玩忽职守行为，尚未构成犯罪的，依法给予行政处分。
明列前提下的处分对象及认定核对
-/
def check_314e16b7b217_71 : Rule :=
  ⟨"行政机关工作人员在建设工程监督管理工作中有徇私舞弊、泄露秘密、索贿受贿、滥用职权或者玩忽职守行为，尚未构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_314e16b7b217_71 (e : Evidence) :
    inspectCase check_314e16b7b217_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314e16b7b217_71.situation = .yes ∧ e.responseScope check_314e16b7b217_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314e16b7b217_71.branch e = .yes ∧
    e.record check_314e16b7b217_71.branch check_314e16b7b217_71.response = .yes :=
  documented_iff check_314e16b7b217_71 e
example : tests check_314e16b7b217_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第四十七条（节选）　国家机关及其工作人员在无线电管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_930d5c4b7697_47 : Rule :=
  ⟨"国家机关及其工作人员在无线电管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_930d5c4b7697_47 (e : Evidence) :
    inspectCase check_930d5c4b7697_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_930d5c4b7697_47.situation = .yes ∧ e.responseScope check_930d5c4b7697_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_930d5c4b7697_47.branch e = .yes ∧
    e.record check_930d5c4b7697_47.branch check_930d5c4b7697_47.response = .yes :=
  documented_iff check_930d5c4b7697_47 e
example : tests check_930d5c4b7697_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十五条（节选）　国家工作人员在机场管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_c16980c9bd82_55 : Rule :=
  ⟨"国家工作人员在机场管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_c16980c9bd82_55 (e : Evidence) :
    inspectCase check_c16980c9bd82_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c16980c9bd82_55.situation = .yes ∧ e.responseScope check_c16980c9bd82_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c16980c9bd82_55.branch e = .yes ∧
    e.record check_c16980c9bd82_55.branch check_c16980c9bd82_55.response = .yes :=
  documented_iff check_c16980c9bd82_55 e
example : tests check_c16980c9bd82_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第十九条（节选）　饮酒后驾驶机动车的，处以1000元罚款；
明列前提下的处罚条件及认定核对
-/
def check_7470114e96e0_19 : Rule :=
  ⟨"饮酒后驾驶机动车的", "处以1000元罚款", .impose⟩
theorem rule_7470114e96e0_19 (e : Evidence) :
    inspectCase check_7470114e96e0_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_19.situation = .yes ∧ e.responseScope check_7470114e96e0_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_19.branch e = .yes ∧
    e.record check_7470114e96e0_19.branch check_7470114e96e0_19.response = .yes :=
  documented_iff check_7470114e96e0_19 e
example : tests check_7470114e96e0_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十三条（节选）　驾驶拼装或者报废的摩托车、拖拉机上道路行驶的，未从事营运的处以200元罚款；
明列前提下的处罚条件及认定核对
-/
def check_7470114e96e0_23 : Rule :=
  ⟨"驾驶拼装或者报废的摩托车、拖拉机上道路行驶的", "未从事营运的处以200元罚款", .impose⟩
theorem rule_7470114e96e0_23 (e : Evidence) :
    inspectCase check_7470114e96e0_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_23.situation = .yes ∧ e.responseScope check_7470114e96e0_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_23.branch e = .yes ∧
    e.record check_7470114e96e0_23.branch check_7470114e96e0_23.response = .yes :=
  documented_iff check_7470114e96e0_23 e
example : tests check_7470114e96e0_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第二十七条（节选）　在高速公路上驾驶机动车倒车、逆行、试车、穿越中央分隔带掉头或者学习驾驶机动车的，处以200元罚款。
明列前提下的处罚条件及认定核对
-/
def check_7470114e96e0_27 : Rule :=
  ⟨"在高速公路上驾驶机动车倒车、逆行、试车、穿越中央分隔带掉头或者学习驾驶机动车的", "处以200元罚款", .impose⟩
theorem rule_7470114e96e0_27 (e : Evidence) :
    inspectCase check_7470114e96e0_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_27.situation = .yes ∧ e.responseScope check_7470114e96e0_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_27.branch e = .yes ∧
    e.record check_7470114e96e0_27.branch check_7470114e96e0_27.response = .yes :=
  documented_iff check_7470114e96e0_27 e
example : tests check_7470114e96e0_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省道路交通安全违法行为罚款规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ccb1300d00
原文节选
第三十二条（节选）　出售已达到报废标准的机动车的，处以销售金额等额罚款。
明列前提下的处罚条件及认定核对
-/
def check_7470114e96e0_32 : Rule :=
  ⟨"出售已达到报废标准的机动车的", "处以销售金额等额罚款", .impose⟩
theorem rule_7470114e96e0_32 (e : Evidence) :
    inspectCase check_7470114e96e0_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7470114e96e0_32.situation = .yes ∧ e.responseScope check_7470114e96e0_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7470114e96e0_32.branch e = .yes ∧
    e.record check_7470114e96e0_32.branch check_7470114e96e0_32.response = .yes :=
  documented_iff check_7470114e96e0_32 e
example : tests check_7470114e96e0_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第三十一条（节选）　违反本条例规定，县级以上人民政府盐业主管、市场监管、卫生健康、物资储备等部门工作人员滥用职权、徇私舞弊、玩忽职守，尚未构成犯罪的，依法给予处分。
明列前提下的处分对象及认定核对
-/
def check_573fc46674df_31 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府盐业主管、市场监管、卫生健康、物资储备等部门工作人员滥用职权、徇私舞弊、玩忽职守，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_573fc46674df_31 (e : Evidence) :
    inspectCase check_573fc46674df_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_573fc46674df_31.situation = .yes ∧ e.responseScope check_573fc46674df_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_573fc46674df_31.branch e = .yes ∧
    e.record check_573fc46674df_31.branch check_573fc46674df_31.response = .yes :=
  documented_iff check_573fc46674df_31 e
example : tests check_573fc46674df_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

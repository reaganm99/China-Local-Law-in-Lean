import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十二条（节选）　本条例施行前已经建成的公园，园内绿地面积未达到规定标准的，应当采取措施增加绿地，不得新建、扩建各类建（构）筑物。
同案履行及禁止核对
-/
def check_91a3e2e534f7_12 : Rule :=
  ⟨"本条例施行前已经建成的公园，园内绿地面积未达到规定标准的，应当", "采取措施增加绿地", "不得", "新建、扩建各类建（构）筑物", .mustNot⟩
theorem rule_91a3e2e534f7_12 (e : Evidence) :
    review check_91a3e2e534f7_12 e = .met ↔ complete check_91a3e2e534f7_12 e :=
  met_iff check_91a3e2e534f7_12 e
example : tests check_91a3e2e534f7_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第三十七条（节选）　遇有抢险救灾或者其他特殊情况时，经营者应当服从市交通部门对车辆的统一调度，组织疏运。
并列行动分别核对
-/
def check_11d0d8697cc2_37 : Rule :=
  ⟨"遇有抢险救灾或者其他特殊情况时，经营者应当", "服从市交通部门对车辆的统一调度", "", "组织疏运", .must⟩
theorem rule_11d0d8697cc2_37 (e : Evidence) :
    review check_11d0d8697cc2_37 e = .met ↔ complete check_11d0d8697cc2_37 e :=
  met_iff check_11d0d8697cc2_37 e
example : tests check_11d0d8697cc2_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第十二条（节选）　互联网租赁自行车应当在公共停车场所以及划定的停车区域等规定的地点有序停放，不得影响城市容貌和通行。
同案履行及禁止核对
-/
def check_383742da7f32_12 : Rule :=
  ⟨"互联网租赁自行车应当", "在公共停车场所以及划定的停车区域等规定的地点有序停放", "不得", "影响城市容貌和通行", .mustNot⟩
theorem rule_383742da7f32_12 (e : Evidence) :
    review check_383742da7f32_12 e = .met ↔ complete check_383742da7f32_12 e :=
  met_iff check_383742da7f32_12 e
example : tests check_383742da7f32_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第二十条（节选）　在本市从事房屋安全鉴定活动的单位应当具有独立的法人资格，并具备相应的专业技术人员和必要的专业性设备、设施。
同案两步履行核对
-/
def check_60382a2061a4_20 : Rule :=
  ⟨"在本市从事房屋安全鉴定活动的单位应当", "具有独立的法人资格", "并", "具备相应的专业技术人员和必要的专业性设备、设施", .must⟩
theorem rule_60382a2061a4_20 (e : Evidence) :
    review check_60382a2061a4_20 e = .met ↔ complete check_60382a2061a4_20 e :=
  met_iff check_60382a2061a4_20 e
example : tests check_60382a2061a4_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十三条（节选）　消防车、消防船艇等消防交通工具前往执行火灾扑救或者应急救援任务时，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和指挥信号的限制，其他车辆、船舶以及行人应当让行，不得穿插超越；
同案履行及禁止核对
-/
def check_bb1b3e249e94_33 : Rule :=
  ⟨"消防车、消防船艇等消防交通工具前往执行火灾扑救或者应急救援任务时，在确保安全的前提下，不受行驶速度、行驶路线、行驶方向和指挥信号的限制，其他车辆、船舶以及行人应当", "让行", "不得", "穿插超越", .mustNot⟩
theorem rule_bb1b3e249e94_33 (e : Evidence) :
    review check_bb1b3e249e94_33 e = .met ↔ complete check_bb1b3e249e94_33 e :=
  met_iff check_bb1b3e249e94_33 e
example : tests check_bb1b3e249e94_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第四条（节选）　湿地保护应当尊重自然、顺应自然、保护自然，维护湿地生态系统的完整性和稳定性。
并列行动分别核对
-/
def check_0ce9a4b9a5e4_4 : Rule :=
  ⟨"湿地保护应当", "尊重自然、顺应自然、保护自然", "", "维护湿地生态系统的完整性和稳定性", .must⟩
theorem rule_0ce9a4b9a5e4_4 (e : Evidence) :
    review check_0ce9a4b9a5e4_4 e = .met ↔ complete check_0ce9a4b9a5e4_4 e :=
  met_iff check_0ce9a4b9a5e4_4 e
example : tests check_0ce9a4b9a5e4_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第六条（节选）　管道供气规划区域内的新建、改建、扩建项目，旧城改造和新区开发，应当按照燃气专项规划配套建设管道燃气设施，并与主体工程同时设计、同时施工、同时竣工验收。
同案两步履行核对
-/
def check_a85441047056_6 : Rule :=
  ⟨"管道供气规划区域内的新建、改建、扩建项目，旧城改造和新区开发，应当", "按照燃气专项规划配套建设管道燃气设施", "并", "与主体工程同时设计、同时施工、同时竣工验收", .must⟩
theorem rule_a85441047056_6 (e : Evidence) :
    review check_a85441047056_6 e = .met ↔ complete check_a85441047056_6 e :=
  met_iff check_a85441047056_6 e
example : tests check_a85441047056_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十八条（节选）　车站、机场、商场、港口、广场、公园等公共场所，单位和住宅小区，应当设置健康教育宣传栏，开展健康教育宣传。
并列行动分别核对
-/
def check_6b5b02c7cf71_18 : Rule :=
  ⟨"车站、机场、商场、港口、广场、公园等公共场所，单位和住宅小区，应当", "设置健康教育宣传栏", "", "开展健康教育宣传", .must⟩
theorem rule_6b5b02c7cf71_18 (e : Evidence) :
    review check_6b5b02c7cf71_18 e = .met ↔ complete check_6b5b02c7cf71_18 e :=
  met_iff check_6b5b02c7cf71_18 e
example : tests check_6b5b02c7cf71_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十五条（节选）　驾驶电动自行车、超标电动自行车应当遵守交通信号灯、交通标志、交通标线的指示，服从交通警察的指挥。
并列行动分别核对
-/
def check_c6156c519629_35 : Rule :=
  ⟨"驾驶电动自行车、超标电动自行车应当", "遵守交通信号灯、交通标志、交通标线的指示", "", "服从交通警察的指挥", .must⟩
theorem rule_c6156c519629_35 (e : Evidence) :
    review check_c6156c519629_35 e = .met ↔ complete check_c6156c519629_35 e :=
  met_iff check_c6156c519629_35 e
example : tests check_c6156c519629_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第三十九条（节选）　电动自行车和超标电动自行车应当按照指定地点有序停放，不得阻挡盲道和影响行人、车辆通行。
同案履行及禁止核对
-/
def check_c6156c519629_39 : Rule :=
  ⟨"电动自行车和超标电动自行车应当", "按照指定地点有序停放", "不得", "阻挡盲道和影响行人、车辆通行", .mustNot⟩
theorem rule_c6156c519629_39 (e : Evidence) :
    review check_c6156c519629_39 e = .met ↔ complete check_c6156c519629_39 e :=
  met_iff check_c6156c519629_39 e
example : tests check_c6156c519629_39 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第十条（节选）　街道办事处、居（村）民委员会、物业服务企业在本区域内发现违法建筑的，应当及时向城管执法部门或者主城区以外的镇人民政府报告，并协助防控和处置违法建筑。
同案两步履行核对
-/
def check_8ed4966f512e_10 : Rule :=
  ⟨"街道办事处、居（村）民委员会、物业服务企业在本区域内发现违法建筑的，应当", "及时向城管执法部门或者主城区以外的镇人民政府报告", "并", "协助防控和处置违法建筑", .must⟩
theorem rule_8ed4966f512e_10 (e : Evidence) :
    review check_8ed4966f512e_10 e = .met ↔ complete check_8ed4966f512e_10 e :=
  met_iff check_8ed4966f512e_10 e
example : tests check_8ed4966f512e_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

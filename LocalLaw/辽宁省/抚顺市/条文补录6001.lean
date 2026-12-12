import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十六条（节选）　经营者应当保障体育经营场所的良好秩序，制止不文明、不健康的行为。
并列行动分别核对
-/
def check_cb23beb2c0ac_16 : Rule :=
  ⟨"经营者应当", "保障体育经营场所的良好秩序", "", "制止不文明、不健康的行为", .must⟩
theorem rule_cb23beb2c0ac_16 (e : Evidence) :
    review check_cb23beb2c0ac_16 e = .met ↔ complete check_cb23beb2c0ac_16 e :=
  met_iff check_cb23beb2c0ac_16 e
example : tests check_cb23beb2c0ac_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第二十一条（节选）　旅游景区（点）的配套服务设施应当统一规划、合理布局，不得影响旅游景区（点）的景容。
同案履行及禁止核对
-/
def check_81282ad65c31_21 : Rule :=
  ⟨"旅游景区（点）的配套服务设施应当", "统一规划、合理布局", "不得", "影响旅游景区（点）的景容", .mustNot⟩
theorem rule_81282ad65c31_21 (e : Evidence) :
    review check_81282ad65c31_21 e = .met ↔ complete check_81282ad65c31_21 e :=
  met_iff check_81282ad65c31_21 e
example : tests check_81282ad65c31_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第十九条（节选）　畜力车进入市区必须配置粪兜和清扫工具，不得撒落粪便和其他杂物。
同案履行及禁止核对
-/
def check_06e405dce61d_19 : Rule :=
  ⟨"畜力车进入市区必须", "配置粪兜和清扫工具", "不得", "撒落粪便和其他杂物", .mustNot⟩
theorem rule_06e405dce61d_19 (e : Evidence) :
    review check_06e405dce61d_19 e = .met ↔ complete check_06e405dce61d_19 e :=
  met_iff check_06e405dce61d_19 e
example : tests check_06e405dce61d_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第二十一条（节选）　建筑施工现场应当采取保护措施，不得损毁花草树木和绿化设施。
同案履行及禁止核对
-/
def check_f6ee7d367eff_21 : Rule :=
  ⟨"建筑施工现场应当", "采取保护措施", "不得", "损毁花草树木和绿化设施", .mustNot⟩
theorem rule_f6ee7d367eff_21 (e : Evidence) :
    review check_f6ee7d367eff_21 e = .met ↔ complete check_f6ee7d367eff_21 e :=
  met_iff check_f6ee7d367eff_21 e
example : tests check_f6ee7d367eff_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第二十条（节选）　客运出租汽车应当在许可的营运区域内从事客运出租汽车营运，不得在许可的营运区域外从事候客经营活动。
同案履行及禁止核对
-/
def check_b84f5c8a54a7_20 : Rule :=
  ⟨"客运出租汽车应当", "在许可的营运区域内从事客运出租汽车营运", "不得", "在许可的营运区域外从事候客经营活动", .mustNot⟩
theorem rule_b84f5c8a54a7_20 (e : Evidence) :
    review check_b84f5c8a54a7_20 e = .met ↔ complete check_b84f5c8a54a7_20 e :=
  met_iff check_b84f5c8a54a7_20 e
example : tests check_b84f5c8a54a7_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十一条（节选）　学校对于有不良行为的未成年学生，应当会同其父母或者其他监护人进行教育、帮助，不得强制或者变相强制未成年学生停学、转学、退学。
同案履行及禁止核对
-/
def check_010531181eae_11 : Rule :=
  ⟨"学校对于有不良行为的未成年学生，应当", "会同其父母或者其他监护人进行教育、帮助", "不得", "强制或者变相强制未成年学生停学、转学、退学", .mustNot⟩
theorem rule_010531181eae_11 (e : Evidence) :
    review check_010531181eae_11 e = .met ↔ complete check_010531181eae_11 e :=
  met_iff check_010531181eae_11 e
example : tests check_010531181eae_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第十七条（节选）　主汛期河道管理范围内必须停止一切影响行洪安全的采掘、施工及其他生产、经营活动，并及时清理或者清除阻水障碍物。
同案两步履行核对
-/
def check_7bc2d5dfc859_17 : Rule :=
  ⟨"主汛期河道管理范围内必须", "停止一切影响行洪安全的采掘、施工及其他生产、经营活动", "并", "及时清理或者清除阻水障碍物", .must⟩
theorem rule_7bc2d5dfc859_17 (e : Evidence) :
    review check_7bc2d5dfc859_17 e = .met ↔ complete check_7bc2d5dfc859_17 e :=
  met_iff check_7bc2d5dfc859_17 e
example : tests check_7bc2d5dfc859_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

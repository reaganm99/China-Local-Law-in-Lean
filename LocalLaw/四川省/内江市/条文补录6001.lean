import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十七条（节选）　提请常务委员会会议审议的地方性法规案，应当于常务委员会会议举行十五日前报送常务委员会，并附地方性法规草案文本、说明以及论证情况、听证情况和立法风险评估情况等有关资料。
同案两步履行核对
-/
def check_0ce8f41ab7e1_37 : Rule :=
  ⟨"提请常务委员会会议审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送常务委员会", "并", "附地方性法规草案文本、说明以及论证情况、听证情况和立法风险评估情况等有关资料", .must⟩
theorem rule_0ce8f41ab7e1_37 (e : Evidence) :
    review check_0ce8f41ab7e1_37 e = .met ↔ complete check_0ce8f41ab7e1_37 e :=
  met_iff check_0ce8f41ab7e1_37 e
example : tests check_0ce8f41ab7e1_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十七条（节选）　政务服务中心应当设置问题反映窗口，及时协调解决市场主体办事过程中的疑难问题；
并列行动分别核对
-/
def check_8dd29563165c_17 : Rule :=
  ⟨"政务服务中心应当", "设置问题反映窗口", "", "及时协调解决市场主体办事过程中的疑难问题", .must⟩
theorem rule_8dd29563165c_17 (e : Evidence) :
    review check_8dd29563165c_17 e = .met ↔ complete check_8dd29563165c_17 e :=
  met_iff check_8dd29563165c_17 e
example : tests check_8dd29563165c_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第二十二条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_3a2a65458642_22 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_3a2a65458642_22 (e : Evidence) :
    review check_3a2a65458642_22 e = .met ↔ complete check_3a2a65458642_22 e :=
  met_iff check_3a2a65458642_22 e
example : tests check_3a2a65458642_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《内江市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
原文节选
第十二条（节选）　新建、改建或者扩建建设项目，应当按照生活垃圾管理专项规划和相关标准配套建设生活垃圾设施，并与主体工程同步设计、同步建设、同步验收、同步使用。
同案两步履行核对
-/
def check_d0bb90d4f38e_12 : Rule :=
  ⟨"新建、改建或者扩建建设项目，应当", "按照生活垃圾管理专项规划和相关标准配套建设生活垃圾设施", "并", "与主体工程同步设计、同步建设、同步验收、同步使用", .must⟩
theorem rule_d0bb90d4f38e_12 (e : Evidence) :
    review check_d0bb90d4f38e_12 e = .met ↔ complete check_d0bb90d4f38e_12 e :=
  met_iff check_d0bb90d4f38e_12 e
example : tests check_d0bb90d4f38e_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

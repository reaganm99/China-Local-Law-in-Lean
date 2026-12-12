import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三十条（节选）　冬枣生产企业、农民专业合作社以及从事冬枣收购的单位或者个人，应当保证其销售的冬枣符合农产品质量安全标准，并按照规定开具承诺达标合格证。
同案两步履行核对
-/
def check_e613b7ffa3e3_30 : Rule :=
  ⟨"冬枣生产企业、农民专业合作社以及从事冬枣收购的单位或者个人，应当", "保证其销售的冬枣符合农产品质量安全标准", "并", "按照规定开具承诺达标合格证", .must⟩
theorem rule_e613b7ffa3e3_30 (e : Evidence) :
    review check_e613b7ffa3e3_30 e = .met ↔ complete check_e613b7ffa3e3_30 e :=
  met_iff check_e613b7ffa3e3_30 e
example : tests check_e613b7ffa3e3_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十七条（节选）　历史文化街区核心保护范围内历史建筑应当保持原貌，不得破坏原有的高度、体量、风格、色彩、材质等。
同案履行及禁止核对
-/
def check_6b1adc7dcc75_27 : Rule :=
  ⟨"历史文化街区核心保护范围内历史建筑应当", "保持原貌", "不得", "破坏原有的高度、体量、风格、色彩、材质等", .mustNot⟩
theorem rule_6b1adc7dcc75_27 (e : Evidence) :
    review check_6b1adc7dcc75_27 e = .met ↔ complete check_6b1adc7dcc75_27 e :=
  met_iff check_6b1adc7dcc75_27 e
example : tests check_6b1adc7dcc75_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十八条（节选）　历史建筑的维护和修缮，应当遵循保护性利用和不改变原状的原则，不得破坏历史建筑外观和内部主体结构。
同案履行及禁止核对
-/
def check_6b1adc7dcc75_28 : Rule :=
  ⟨"历史建筑的维护和修缮，应当", "遵循保护性利用和不改变原状的原则", "不得", "破坏历史建筑外观和内部主体结构", .mustNot⟩
theorem rule_6b1adc7dcc75_28 (e : Evidence) :
    review check_6b1adc7dcc75_28 e = .met ↔ complete check_6b1adc7dcc75_28 e :=
  met_iff check_6b1adc7dcc75_28 e
example : tests check_6b1adc7dcc75_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第十四条（节选）　城市绿地建设应当推广海绵城市建设技术，建设雨水花园、湿地公园、下沉式绿地和植草沟等雨水滞留设施。
并列行动分别核对
-/
def check_2047fc9d98bc_14 : Rule :=
  ⟨"城市绿地建设应当", "推广海绵城市建设技术", "", "建设雨水花园、湿地公园、下沉式绿地和植草沟等雨水滞留设施", .must⟩
theorem rule_2047fc9d98bc_14 (e : Evidence) :
    review check_2047fc9d98bc_14 e = .met ↔ complete check_2047fc9d98bc_14 e :=
  met_iff check_2047fc9d98bc_14 e
example : tests check_2047fc9d98bc_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十八条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_2db1b8a357d7_28 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_2db1b8a357d7_28 (e : Evidence) :
    review check_2db1b8a357d7_28 e = .met ↔ complete check_2db1b8a357d7_28 e :=
  met_iff check_2db1b8a357d7_28 e
example : tests check_2db1b8a357d7_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文节选
第十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定时间、路线行驶。
同案两步履行核对
-/
def check_1135f33da792_17 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定时间、路线行驶", .must⟩
theorem rule_1135f33da792_17 (e : Evidence) :
    review check_1135f33da792_17 e = .met ↔ complete check_1135f33da792_17 e :=
  met_iff check_1135f33da792_17 e
example : tests check_1135f33da792_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

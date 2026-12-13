import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第二十二条（节选）　研发机构、高等院校及其他事业单位科技人员经所在单位同意，并签订离岗协议后，可以离岗实施科技成果转化行为。
参照事件与行动次序核对
-/
def check_063ba18f75c9_22 : Rule :=
  ⟨"研发机构、高等院校及其他事业单位科技人员经所在单位同意，并签订离岗协议", .after, .option, "离岗实施科技成果转化行为"⟩
theorem rule_063ba18f75c9_22 (e : Evidence) :
    review check_063ba18f75c9_22 e = present check_063ba18f75c9_22.mode ↔ matched check_063ba18f75c9_22 e :=
  present_iff check_063ba18f75c9_22 e
example : tests check_063ba18f75c9_22 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .exercised] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第十五条（节选）　人力资源社会保障行政部门实施劳动监察时，可以向用人单位发出劳动监察询问通知书，
参照事件与行动次序核对
-/
def check_3721f41a2614_15 : Rule :=
  ⟨"人力资源社会保障行政部门实施劳动监察", .during, .option, "向用人单位发出劳动监察询问通知书"⟩
theorem rule_3721f41a2614_15 (e : Evidence) :
    review check_3721f41a2614_15 e = present check_3721f41a2614_15.mode ↔ matched check_3721f41a2614_15 e :=
  present_iff check_3721f41a2614_15 e
example : tests check_3721f41a2614_15 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第十二条（节选）　代表在出席本级人民代表大会会议前，应当围绕会议议题通过多种方式听取人民群众的意见和要求，
参照事件与行动次序核对
-/
def check_45c62a798ac7_12 : Rule :=
  ⟨"代表在出席本级人民代表大会会议", .before, .duty, "围绕会议议题通过多种方式听取人民群众的意见和要求"⟩
theorem rule_45c62a798ac7_12 (e : Evidence) :
    review check_45c62a798ac7_12 e = present check_45c62a798ac7_12.mode ↔ matched check_45c62a798ac7_12 e :=
  present_iff check_45c62a798ac7_12 e
example : tests check_45c62a798ac7_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十五条（节选）　提质询案的常务委员会组成人员的过半数对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_3bc990566fe4_55 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_3bc990566fe4_55 (e : Evidence) :
    review check_3bc990566fe4_55 e = present check_3bc990566fe4_55.mode ↔ matched check_3bc990566fe4_55 e :=
  present_iff check_3bc990566fe4_55 e
example : tests check_3bc990566fe4_55 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第十七条（节选）　任何单位和个人在生产建设和生活活动中造成水土流失的，必须限期进行治理，
条件与行为同案核对
-/
def check_0ce113956418_17 : Rule :=
  ⟨"任何单位和个人在生产建设和生活活动中造成水土流失", .condition, .duty, "限期进行治理"⟩
theorem rule_0ce113956418_17 (e : Evidence) :
    review check_0ce113956418_17 e = present check_0ce113956418_17.mode ↔ matched check_0ce113956418_17 e :=
  present_iff check_0ce113956418_17 e
example : tests check_0ce113956418_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第二十八条（节选）　工会劳动法律监督委员会委员和监督员履行职责需要占用工作时间的，应当事先征求用人单位意见，
条件与行为同案核对
-/
def check_b1b055269ebd_28 : Rule :=
  ⟨"工会劳动法律监督委员会委员和监督员履行职责需要占用工作时间", .condition, .duty, "事先征求用人单位意见"⟩
theorem rule_b1b055269ebd_28 (e : Evidence) :
    review check_b1b055269ebd_28 e = present check_b1b055269ebd_28.mode ↔ matched check_b1b055269ebd_28 e :=
  present_iff check_b1b055269ebd_28 e
example : tests check_b1b055269ebd_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第三十二条（节选）　民办学校终止时，应当妥善安置在校学生，
参照事件与行动次序核对
-/
def check_3235798723b2_32 : Rule :=
  ⟨"民办学校终止", .during, .duty, "妥善安置在校学生"⟩
theorem rule_3235798723b2_32 (e : Evidence) :
    review check_3235798723b2_32 e = present check_3235798723b2_32.mode ↔ matched check_3235798723b2_32 e :=
  present_iff check_3235798723b2_32 e
example : tests check_3235798723b2_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第八条（节选）　省花卉产业管理机构在组织编制省花卉产业发展总体规划时，应当综合考虑气候、地理、资源、文化、市场及运输条件等因素，
参照事件与行动次序核对
-/
def check_a9c82b6ba4c4_8 : Rule :=
  ⟨"省花卉产业管理机构在组织编制省花卉产业发展总体规划", .during, .duty, "综合考虑气候、地理、资源、文化、市场及运输条件等因素"⟩
theorem rule_a9c82b6ba4c4_8 (e : Evidence) :
    review check_a9c82b6ba4c4_8 e = present check_a9c82b6ba4c4_8.mode ↔ matched check_a9c82b6ba4c4_8 e :=
  present_iff check_a9c82b6ba4c4_8 e
example : tests check_a9c82b6ba4c4_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《内蒙古自治区人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e056b0cbb
原文节选
第三条（节选）　代表视察时，应当模范遵纪守法，
参照事件与行动次序核对
-/
def check_353ec9772371_3 : Rule :=
  ⟨"代表视察", .during, .duty, "模范遵纪守法"⟩
theorem rule_353ec9772371_3 (e : Evidence) :
    review check_353ec9772371_3 e = present check_353ec9772371_3.mode ↔ matched check_353ec9772371_3 e :=
  present_iff check_353ec9772371_3 e
example : tests check_353ec9772371_3 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第十七条（节选）　提质询案的常务委员会组成人员过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_84ac6b8d23b8_17 : Rule :=
  ⟨"提质询案的常务委员会组成人员过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_84ac6b8d23b8_17 (e : Evidence) :
    review check_84ac6b8d23b8_17 e = present check_84ac6b8d23b8_17.mode ↔ matched check_84ac6b8d23b8_17 e :=
  present_iff check_84ac6b8d23b8_17 e
example : tests check_84ac6b8d23b8_17 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十条（节选）　提出质询案的代表对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_f3c0ede61e6b_60 : Rule :=
  ⟨"提出质询案的代表对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_f3c0ede61e6b_60 (e : Evidence) :
    review check_f3c0ede61e6b_60 e = present check_f3c0ede61e6b_60.mode ↔ matched check_f3c0ede61e6b_60 e :=
  present_iff check_f3c0ede61e6b_60 e
example : tests check_f3c0ede61e6b_60 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十二条（节选）　代表将代表证遗失的，应当向原选举单位和本级人民代表大会常务委员会，
条件与行为同案核对
-/
def check_527de15b9cc5_52 : Rule :=
  ⟨"代表将代表证遗失", .condition, .duty, "向原选举单位和本级人民代表大会常务委员会"⟩
theorem rule_527de15b9cc5_52 (e : Evidence) :
    review check_527de15b9cc5_52 e = present check_527de15b9cc5_52.mode ↔ matched check_527de15b9cc5_52 e :=
  present_iff check_527de15b9cc5_52 e
example : tests check_527de15b9cc5_52 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第四十一条（节选）　建设项目需要占用土地的，应当符合国土空间规划和土地利用年度计划，
条件与行为同案核对
-/
def check_6e04ed47fe64_41 : Rule :=
  ⟨"建设项目需要占用土地", .condition, .duty, "符合国土空间规划和土地利用年度计划"⟩
theorem rule_6e04ed47fe64_41 (e : Evidence) :
    review check_6e04ed47fe64_41 e = present check_6e04ed47fe64_41.mode ↔ matched check_6e04ed47fe64_41 e :=
  present_iff check_6e04ed47fe64_41 e
example : tests check_6e04ed47fe64_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
原文节选
第二十一条（节选）　向有关个人进行询问时，应当制作询问笔录，
参照事件与行动次序核对
-/
def check_87f5d04844de_21 : Rule :=
  ⟨"向有关个人进行询问", .during, .duty, "制作询问笔录"⟩
theorem rule_87f5d04844de_21 (e : Evidence) :
    review check_87f5d04844de_21 e = present check_87f5d04844de_21.mode ↔ matched check_87f5d04844de_21 e :=
  present_iff check_87f5d04844de_21 e
example : tests check_87f5d04844de_21 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十九条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_875b7914b391_29 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_875b7914b391_29 (e : Evidence) :
    review check_875b7914b391_29 e = present check_875b7914b391_29.mode ↔ matched check_875b7914b391_29 e :=
  present_iff check_875b7914b391_29 e
example : tests check_875b7914b391_29 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

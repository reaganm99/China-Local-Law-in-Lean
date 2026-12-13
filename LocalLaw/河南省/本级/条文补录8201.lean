import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第六十二条（节选）　提质询案的代表对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_f58f26040028_62 : Rule :=
  ⟨"提质询案的代表对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_f58f26040028_62 (e : Evidence) :
    review check_f58f26040028_62 e = present check_f58f26040028_62.mode ↔ matched check_f58f26040028_62 e :=
  present_iff check_f58f26040028_62 e
example : tests check_f58f26040028_62 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二十八条（节选）　监督检查部门工作人员在执行公务时，应当出示检查证件，
参照事件与行动次序核对
-/
def check_3f887d66067d_28 : Rule :=
  ⟨"监督检查部门工作人员在执行公务", .during, .duty, "出示检查证件"⟩
theorem rule_3f887d66067d_28 (e : Evidence) :
    review check_3f887d66067d_28 e = present check_3f887d66067d_28.mode ↔ matched check_3f887d66067d_28 e :=
  present_iff check_3f887d66067d_28 e
example : tests check_3f887d66067d_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第十六条（节选）　人大常委会发现规范性文件可能存在合宪性问题的，应当逐级报告，
条件与行为同案核对
-/
def check_d76a9909748f_16 : Rule :=
  ⟨"人大常委会发现规范性文件可能存在合宪性问题", .condition, .duty, "逐级报告"⟩
theorem rule_d76a9909748f_16 (e : Evidence) :
    review check_d76a9909748f_16 e = present check_d76a9909748f_16.mode ↔ matched check_d76a9909748f_16 e :=
  present_iff check_d76a9909748f_16 e
example : tests check_d76a9909748f_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十三条（节选）　本行政区域内的机关、团体、企业事业单位人口总数足以产生一至三名代表的，可以单独划分选区，
条件与行为同案核对
-/
def check_e172c3ca7463_23 : Rule :=
  ⟨"本行政区域内的机关、团体、企业事业单位人口总数足以产生一至三名代表", .condition, .option, "单独划分选区"⟩
theorem rule_e172c3ca7463_23 (e : Evidence) :
    review check_e172c3ca7463_23 e = present check_e172c3ca7463_23.mode ↔ matched check_e172c3ca7463_23 e :=
  present_iff check_e172c3ca7463_23 e
example : tests check_e172c3ca7463_23 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十二条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_139da42093eb_62 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_139da42093eb_62 (e : Evidence) :
    review check_139da42093eb_62 e = present check_139da42093eb_62.mode ↔ matched check_139da42093eb_62 e :=
  present_iff check_139da42093eb_62 e
example : tests check_139da42093eb_62 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十条（节选）　经批准占用、征收、征用的林地，按照土地管理法律、法规规定收回使用权的，应当复垦还林，
条件与行为同案核对
-/
def check_d27e3fa95473_30 : Rule :=
  ⟨"经批准占用、征收、征用的林地，按照土地管理法律、法规规定收回使用权", .condition, .duty, "复垦还林"⟩
theorem rule_d27e3fa95473_30 (e : Evidence) :
    review check_d27e3fa95473_30 e = present check_d27e3fa95473_30.mode ↔ matched check_d27e3fa95473_30 e :=
  present_iff check_d27e3fa95473_30 e
example : tests check_d27e3fa95473_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十五条（节选）　车辆在高速公路上行驶时，不得倒车、逆行，
参照事件与行动次序核对
-/
def check_36a9e4726305_25 : Rule :=
  ⟨"车辆在高速公路上行驶", .during, .ban, "倒车、逆行"⟩
theorem rule_36a9e4726305_25 (e : Evidence) :
    review check_36a9e4726305_25 e = present check_36a9e4726305_25.mode ↔ matched check_36a9e4726305_25 e :=
  present_iff check_36a9e4726305_25 e
example : tests check_36a9e4726305_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

end LocalLaw.Supplement

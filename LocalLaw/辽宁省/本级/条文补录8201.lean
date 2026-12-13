import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十七条（节选）　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_2f9819b82902_57 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_2f9819b82902_57 (e : Evidence) :
    review check_2f9819b82902_57 e = present check_2f9819b82902_57.mode ↔ matched check_2f9819b82902_57 e :=
  present_iff check_2f9819b82902_57 e
example : tests check_2f9819b82902_57 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第七条（节选）　汉语拼音在公共场所和公共设施以及企业的名称、牌匾及其产品包装、说明和广告中使用时，可以与汉字并用，
参照事件与行动次序核对
-/
def check_0473f72108c5_7 : Rule :=
  ⟨"汉语拼音在公共场所和公共设施以及企业的名称、牌匾及其产品包装、说明和广告中使用", .during, .option, "与汉字并用"⟩
theorem rule_0473f72108c5_7 (e : Evidence) :
    review check_0473f72108c5_7 e = present check_0473f72108c5_7.mode ↔ matched check_0473f72108c5_7 e :=
  present_iff check_0473f72108c5_7 e
example : tests check_0473f72108c5_7 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十四条（节选）　省、市、县、镇人民政府在实施规划时，应当依法合理确定旧城区改建的拆迁和建设规模，
参照事件与行动次序核对
-/
def check_13dc0411ae5a_24 : Rule :=
  ⟨"省、市、县、镇人民政府在实施规划", .during, .duty, "依法合理确定旧城区改建的拆迁和建设规模"⟩
theorem rule_13dc0411ae5a_24 (e : Evidence) :
    review check_13dc0411ae5a_24 e = present check_13dc0411ae5a_24.mode ↔ matched check_13dc0411ae5a_24 e :=
  present_iff check_13dc0411ae5a_24 e
example : tests check_13dc0411ae5a_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十二条（节选）　业主、物业使用人修缮、装饰装修房屋的，应当事先告知物业服务企业，
条件与行为同案核对
-/
def check_c717c743a0b1_72 : Rule :=
  ⟨"业主、物业使用人修缮、装饰装修房屋", .condition, .duty, "事先告知物业服务企业"⟩
theorem rule_c717c743a0b1_72 (e : Evidence) :
    review check_c717c743a0b1_72 e = present check_c717c743a0b1_72.mode ↔ matched check_c717c743a0b1_72 e :=
  present_iff check_c717c743a0b1_72 e
example : tests check_c717c743a0b1_72 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十条（节选）　行政执法人员从事行政执法活动时，应当出示行政执法证件并说明依据和事项，
参照事件与行动次序核对
-/
def check_3c0159d4cd24_20 : Rule :=
  ⟨"行政执法人员从事行政执法活动", .during, .duty, "出示行政执法证件并说明依据和事项"⟩
theorem rule_3c0159d4cd24_20 (e : Evidence) :
    review check_3c0159d4cd24_20 e = present check_3c0159d4cd24_20.mode ↔ matched check_3c0159d4cd24_20 e :=
  present_iff check_3c0159d4cd24_20 e
example : tests check_3c0159d4cd24_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

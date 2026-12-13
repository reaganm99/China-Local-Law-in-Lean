import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第十五条（节选）　代表联名提出的，应当基于代表共同调查研究，
条件与行为同案核对
-/
def check_50fde4d989b9_15 : Rule :=
  ⟨"代表联名提出", .condition, .duty, "基于代表共同调查研究"⟩
theorem rule_50fde4d989b9_15 (e : Evidence) :
    review check_50fde4d989b9_15 e = present check_50fde4d989b9_15.mode ↔ matched check_50fde4d989b9_15 e :=
  present_iff check_50fde4d989b9_15 e
example : tests check_50fde4d989b9_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十条（节选）　主席团认为质询案不属于质询范围时，可以作为询问处理。
参照事件与行动次序核对
-/
def check_98c09cfc92aa_60 : Rule :=
  ⟨"主席团认为质询案不属于质询范围", .during, .option, "作为询问处理"⟩
theorem rule_98c09cfc92aa_60 (e : Evidence) :
    review check_98c09cfc92aa_60 e = present check_98c09cfc92aa_60.mode ↔ matched check_98c09cfc92aa_60 e :=
  present_iff check_98c09cfc92aa_60 e
example : tests check_98c09cfc92aa_60 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十四条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_dd21c7ed0347_44 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_dd21c7ed0347_44 (e : Evidence) :
    review check_dd21c7ed0347_44 e = present check_dd21c7ed0347_44.mode ↔ matched check_dd21c7ed0347_44 e :=
  present_iff check_dd21c7ed0347_44 e
example : tests check_dd21c7ed0347_44 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十五条（节选）　通过减量替代获得主要污染物排放总量指标的建设项目，在替代的排放量未削减完成前，不得核发排污许可证，
参照事件与行动次序核对
-/
def check_af8aece8f9ad_35 : Rule :=
  ⟨"通过减量替代获得主要污染物排放总量指标的建设项目，在替代的排放量未削减完成", .before, .ban, "核发排污许可证"⟩
theorem rule_af8aece8f9ad_35 (e : Evidence) :
    review check_af8aece8f9ad_35 e = present check_af8aece8f9ad_35.mode ↔ matched check_af8aece8f9ad_35 e :=
  present_iff check_af8aece8f9ad_35 e
example : tests check_af8aece8f9ad_35 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .prohibited, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement

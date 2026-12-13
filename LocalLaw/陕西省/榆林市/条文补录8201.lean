import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第三十五条（节选）　环境卫生行政执法人员履行职务时，应当着装整齐，
参照事件与行动次序核对
-/
def check_58291c31fa99_35 : Rule :=
  ⟨"环境卫生行政执法人员履行职务", .during, .duty, "着装整齐"⟩
theorem rule_58291c31fa99_35 (e : Evidence) :
    review check_58291c31fa99_35 e = present check_58291c31fa99_35.mode ↔ matched check_58291c31fa99_35 e :=
  present_iff check_58291c31fa99_35 e
example : tests check_58291c31fa99_35 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
原文节选
第五十三条（节选）　在无定河流域开发、利用和调节、调度水资源时，应当统筹兼顾，
参照事件与行动次序核对
-/
def check_4454751c6179_53 : Rule :=
  ⟨"在无定河流域开发、利用和调节、调度水资源", .during, .duty, "统筹兼顾"⟩
theorem rule_4454751c6179_53 (e : Evidence) :
    review check_4454751c6179_53 e = present check_4454751c6179_53.mode ↔ matched check_4454751c6179_53 e :=
  present_iff check_4454751c6179_53 e
example : tests check_4454751c6179_53 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

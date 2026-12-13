import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第四十八条（节选）　专题询问中提出的意见，由有关专门委员会或者常务委员会办事机构、工作机构整理，结合听取和审议专项工作报告、执法检查报告或者其他报告进行的，可以与相关报告的审议意见综合整理，
条件与行为同案核对
-/
def check_937e2cef25da_48 : Rule :=
  ⟨"专题询问中提出的意见，由有关专门委员会或者常务委员会办事机构、工作机构整理，结合听取和审议专项工作报告、执法检查报告或者其他报告进行", .condition, .option, "与相关报告的审议意见综合整理"⟩
theorem rule_937e2cef25da_48 (e : Evidence) :
    review check_937e2cef25da_48 e = present check_937e2cef25da_48.mode ↔ matched check_937e2cef25da_48 e :=
  present_iff check_937e2cef25da_48 e
example : tests check_937e2cef25da_48 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十七条（节选）　行政执法人员在行政执法时，应当做好对法律、法规、规章的宣传，
参照事件与行动次序核对
-/
def check_012111d661a3_17 : Rule :=
  ⟨"行政执法人员在行政执法", .during, .duty, "做好对法律、法规、规章的宣传"⟩
theorem rule_012111d661a3_17 (e : Evidence) :
    review check_012111d661a3_17 e = present check_012111d661a3_17.mode ↔ matched check_012111d661a3_17 e :=
  present_iff check_012111d661a3_17 e
example : tests check_012111d661a3_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

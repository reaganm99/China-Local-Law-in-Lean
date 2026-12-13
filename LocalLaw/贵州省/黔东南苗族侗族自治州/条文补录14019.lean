import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十六条（节选）　符合条件开展大水面养殖的，应当实行生态养殖。
条件与行为同案核对
-/
def check_5a1b3fc336a1_46 : Rule :=
  ⟨"符合条件开展大水面养殖", .condition, .duty, "实行生态养殖"⟩
theorem rule_5a1b3fc336a1_46 (e : Evidence) :
    review check_5a1b3fc336a1_46 e = present check_5a1b3fc336a1_46.mode ↔ matched check_5a1b3fc336a1_46 e :=
  present_iff check_5a1b3fc336a1_46 e
example : tests check_5a1b3fc336a1_46 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十五条（节选）　拒不采取治理措施的，可以指定有治理能力的单位代为治理，
条件与行为同案核对
-/
def check_1b92b0c33d88_35 : Rule :=
  ⟨"拒不采取治理措施", .condition, .option, "指定有治理能力的单位代为治理"⟩
theorem rule_1b92b0c33d88_35 (e : Evidence) :
    review check_1b92b0c33d88_35 e = present check_1b92b0c33d88_35.mode ↔ matched check_1b92b0c33d88_35 e :=
  present_iff check_1b92b0c33d88_35 e
example : tests check_1b92b0c33d88_35 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

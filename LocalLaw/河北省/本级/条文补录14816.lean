import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第四十八条（节选）　造成损失的，应当依法给予赔偿。
条件与行为同案核对
-/
def check_2e375e61cdda_48 : Rule :=
  ⟨"造成损失", .condition, .duty, "依法给予赔偿"⟩
theorem rule_2e375e61cdda_48 (e : Evidence) :
    review check_2e375e61cdda_48 e = present check_2e375e61cdda_48.mode ↔ matched check_2e375e61cdda_48 e :=
  present_iff check_2e375e61cdda_48 e
example : tests check_2e375e61cdda_48 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

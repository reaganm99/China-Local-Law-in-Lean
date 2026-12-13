import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十九条（节选）　投票选举前，应当再次核对选民名单，
参照事件与行动次序核对
-/
def check_4d4f4eb0ccae_29 : Rule :=
  ⟨"投票选举", .before, .duty, "再次核对选民名单"⟩
theorem rule_4d4f4eb0ccae_29 (e : Evidence) :
    review check_4d4f4eb0ccae_29 e = present check_4d4f4eb0ccae_29.mode ↔ matched check_4d4f4eb0ccae_29 e :=
  present_iff check_4d4f4eb0ccae_29 e
example : tests check_4d4f4eb0ccae_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement

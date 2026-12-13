import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第十八条（节选）　因公共利益需利用城镇绿地地下空间的，应当依法合规，
条件与行为同案核对
-/
def check_861b96fa9ff0_18 : Rule :=
  ⟨"因公共利益需利用城镇绿地地下空间", .condition, .duty, "依法合规"⟩
theorem rule_861b96fa9ff0_18 (e : Evidence) :
    review check_861b96fa9ff0_18 e = present check_861b96fa9ff0_18.mode ↔ matched check_861b96fa9ff0_18 e :=
  present_iff check_861b96fa9ff0_18 e
example : tests check_861b96fa9ff0_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

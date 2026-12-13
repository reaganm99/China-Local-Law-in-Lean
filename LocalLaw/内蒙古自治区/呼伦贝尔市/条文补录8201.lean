import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第十五条（节选）　单位饲养护卫犬的，应当有专门场所和安全防护设施，
条件与行为同案核对
-/
def check_3802efd37c2e_15 : Rule :=
  ⟨"单位饲养护卫犬", .condition, .duty, "有专门场所和安全防护设施"⟩
theorem rule_3802efd37c2e_15 (e : Evidence) :
    review check_3802efd37c2e_15 e = present check_3802efd37c2e_15.mode ↔ matched check_3802efd37c2e_15 e :=
  present_iff check_3802efd37c2e_15 e
example : tests check_3802efd37c2e_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

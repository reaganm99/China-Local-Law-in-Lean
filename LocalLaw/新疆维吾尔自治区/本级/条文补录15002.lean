import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十七条（节选）　承包期内，承包方自愿交回承包地的，应当提前六个月以书面形式通知发包方，
条件与行为同案核对
-/
def check_1a0bd231b1a7_27 : Rule :=
  ⟨"承包期内，承包方自愿交回承包地", .condition, .duty, "提前六个月以书面形式通知发包方"⟩
theorem rule_1a0bd231b1a7_27 (e : Evidence) :
    review check_1a0bd231b1a7_27 e = present check_1a0bd231b1a7_27.mode ↔ matched check_1a0bd231b1a7_27 e :=
  present_iff check_1a0bd231b1a7_27 e
example : tests check_1a0bd231b1a7_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

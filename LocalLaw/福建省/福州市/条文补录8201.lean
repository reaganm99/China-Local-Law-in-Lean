import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十三条（节选）　已建成的公园绿化用地比例未达到规定标准的，应当调整达到规定标准，
条件与行为同案核对
-/
def check_db2744900f6b_13 : Rule :=
  ⟨"已建成的公园绿化用地比例未达到规定标准", .condition, .duty, "调整达到规定标准"⟩
theorem rule_db2744900f6b_13 (e : Evidence) :
    review check_db2744900f6b_13 e = present check_db2744900f6b_13.mode ↔ matched check_db2744900f6b_13 e :=
  present_iff check_db2744900f6b_13 e
example : tests check_db2744900f6b_13 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

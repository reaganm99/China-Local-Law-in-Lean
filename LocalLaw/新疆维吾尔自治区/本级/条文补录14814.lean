import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十二条（节选）　主任、副主任的当选人中没有妇女，但委员的候选人或者参选人中有妇女获得过半数选票的，应当首先确定得票最多的妇女当选委员，
条件与行为同案核对
-/
def check_dbf913d3f972_32 : Rule :=
  ⟨"主任、副主任的当选人中没有妇女，但委员的候选人或者参选人中有妇女获得过半数选票", .condition, .duty, "首先确定得票最多的妇女当选委员"⟩
theorem rule_dbf913d3f972_32 (e : Evidence) :
    review check_dbf913d3f972_32 e = present check_dbf913d3f972_32.mode ↔ matched check_dbf913d3f972_32 e :=
  present_iff check_dbf913d3f972_32 e
example : tests check_dbf913d3f972_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

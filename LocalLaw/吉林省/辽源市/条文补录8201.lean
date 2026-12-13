import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十二条（节选）　在建（构）筑物临街外立面的窗户、阳台设置防护安全设施的，应当采用内侧安装或者隐形防护网等方式设置，
条件与行为同案核对
-/
def check_6e7b49deac7d_12 : Rule :=
  ⟨"在建（构）筑物临街外立面的窗户、阳台设置防护安全设施", .condition, .duty, "采用内侧安装或者隐形防护网等方式设置"⟩
theorem rule_6e7b49deac7d_12 (e : Evidence) :
    review check_6e7b49deac7d_12 e = present check_6e7b49deac7d_12.mode ↔ matched check_6e7b49deac7d_12 e :=
  present_iff check_6e7b49deac7d_12 e
example : tests check_6e7b49deac7d_12 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

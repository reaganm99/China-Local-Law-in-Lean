import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《伊犁哈萨克自治州民宿管理与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
原文节选
第十条（节选）　提供餐饮服务的，应当配备油烟净化处理设施，
条件与行为同案核对
-/
def check_524ed0691548_10 : Rule :=
  ⟨"提供餐饮服务", .condition, .duty, "配备油烟净化处理设施"⟩
theorem rule_524ed0691548_10 (e : Evidence) :
    review check_524ed0691548_10 e = present check_524ed0691548_10.mode ↔ matched check_524ed0691548_10 e :=
  present_iff check_524ed0691548_10 e
example : tests check_524ed0691548_10 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

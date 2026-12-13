import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第十一条（节选）　改建、扩建建筑物，因客观条件限制无法按照建设项目停车设施配建标准配建停车场的，应当择地另建或者采取其他补救措施，
条件与行为同案核对
-/
def check_5ddcb8b48d9d_11 : Rule :=
  ⟨"改建、扩建建筑物，因客观条件限制无法按照建设项目停车设施配建标准配建停车场", .condition, .duty, "择地另建或者采取其他补救措施"⟩
theorem rule_5ddcb8b48d9d_11 (e : Evidence) :
    review check_5ddcb8b48d9d_11 e = present check_5ddcb8b48d9d_11.mode ↔ matched check_5ddcb8b48d9d_11 e :=
  present_iff check_5ddcb8b48d9d_11 e
example : tests check_5ddcb8b48d9d_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

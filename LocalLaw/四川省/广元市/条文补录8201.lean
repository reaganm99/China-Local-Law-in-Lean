import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十五条（节选）　若有特殊情况需要调整年度立法计划中的立法项目的，由有关的专门委员会或者常务委员会工作机构提出调整意见报主任会议决定，涉及需要省人民代表大会常务委员会审查批准的立法项目的，应当报省人民代表大会常务委员会法制工作机构。
条件与行为同案核对
-/
def check_b6c931c2d55c_15 : Rule :=
  ⟨"若有特殊情况需要调整年度立法计划中的立法项目的，由有关的专门委员会或者常务委员会工作机构提出调整意见报主任会议决定，涉及需要省人民代表大会常务委员会审查批准的立法项目", .condition, .duty, "报省人民代表大会常务委员会法制工作机构"⟩
theorem rule_b6c931c2d55c_15 (e : Evidence) :
    review check_b6c931c2d55c_15 e = present check_b6c931c2d55c_15.mode ↔ matched check_b6c931c2d55c_15 e :=
  present_iff check_b6c931c2d55c_15 e
example : tests check_b6c931c2d55c_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

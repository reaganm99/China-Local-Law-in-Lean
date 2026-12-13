import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五十四条（节选）　法制委员会和有关的专门委员会审议法规案，或者常务委员会有关工作机构审查法规案时，认为法规草案与本市其他法规相关规定不一致，需要修改或者废止本市其他法规相关规定的，应当提出处理意见。
条件与行为同案核对
-/
def check_69034bfeb53f_54 : Rule :=
  ⟨"法制委员会和有关的专门委员会审议法规案，或者常务委员会有关工作机构审查法规案时，认为法规草案与本市其他法规相关规定不一致，需要修改或者废止本市其他法规相关规定", .condition, .duty, "提出处理意见"⟩
theorem rule_69034bfeb53f_54 (e : Evidence) :
    review check_69034bfeb53f_54 e = present check_69034bfeb53f_54.mode ↔ matched check_69034bfeb53f_54 e :=
  present_iff check_69034bfeb53f_54 e
example : tests check_69034bfeb53f_54 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

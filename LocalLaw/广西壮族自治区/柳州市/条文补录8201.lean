import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第五十五条（节选）　国家机关、社会团体、企业事业组织以及公民认为市人民政府规章同上位法相抵触的，可以向市人民代表大会常务委员会书面提出进行审查的要求或者建议，
条件与行为同案核对
-/
def check_625dff11d637_55 : Rule :=
  ⟨"国家机关、社会团体、企业事业组织以及公民认为市人民政府规章同上位法相抵触", .condition, .option, "向市人民代表大会常务委员会书面提出进行审查的要求或者建议"⟩
theorem rule_625dff11d637_55 (e : Evidence) :
    review check_625dff11d637_55 e = present check_625dff11d637_55.mode ↔ matched check_625dff11d637_55 e :=
  present_iff check_625dff11d637_55 e
example : tests check_625dff11d637_55 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

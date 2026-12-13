import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第六十条（节选）　规章实施满两年，经过评估、论证，市人民政府认为需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件与行为同案核对
-/
def check_fa1053320658_60 : Rule :=
  ⟨"规章实施满两年，经过评估、论证，市人民政府认为需要继续实施规章所规定的行政措施", .condition, .duty, "提请市人民代表大会或者其常务委员会制定地方性法规"⟩
theorem rule_fa1053320658_60 (e : Evidence) :
    review check_fa1053320658_60 e = present check_fa1053320658_60.mode ↔ matched check_fa1053320658_60 e :=
  present_iff check_fa1053320658_60 e
example : tests check_fa1053320658_60 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十九条（节选）　从事车辆清洗、维修经营活动的，应当保持场所整洁，
条件与行为同案核对
-/
def check_b29cbe1416e3_39 : Rule :=
  ⟨"从事车辆清洗、维修经营活动", .condition, .duty, "保持场所整洁"⟩
theorem rule_b29cbe1416e3_39 (e : Evidence) :
    review check_b29cbe1416e3_39 e = present check_b29cbe1416e3_39.mode ↔ matched check_b29cbe1416e3_39 e :=
  present_iff check_b29cbe1416e3_39 e
example : tests check_b29cbe1416e3_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

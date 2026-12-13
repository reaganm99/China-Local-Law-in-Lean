import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零三条（节选）　设区的市的地方性法规与新制定的省的地方性法规不一致，适用省的地方性法规，但省人民代表大会及其常务委员会认为设区的市的地方性法规有必要保留的，可以在省的地方性法规中规定设区的市的地方性法规仍然有效。
条件与行为同案核对
-/
def check_a9ef6a47ad76_103 : Rule :=
  ⟨"设区的市的地方性法规与新制定的省的地方性法规不一致，适用省的地方性法规，但省人民代表大会及其常务委员会认为设区的市的地方性法规有必要保留", .condition, .option, "在省的地方性法规中规定设区的市的地方性法规仍然有效"⟩
theorem rule_a9ef6a47ad76_103 (e : Evidence) :
    review check_a9ef6a47ad76_103 e = present check_a9ef6a47ad76_103.mode ↔ matched check_a9ef6a47ad76_103 e :=
  present_iff check_a9ef6a47ad76_103 e
example : tests check_a9ef6a47ad76_103 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三十七条（节选）　调解简单纠纷的，可以不作全程记录，
条件与行为同案核对
-/
def check_7bba3c8420ee_37 : Rule :=
  ⟨"调解简单纠纷", .condition, .option, "不作全程记录"⟩
theorem rule_7bba3c8420ee_37 (e : Evidence) :
    review check_7bba3c8420ee_37 e = present check_7bba3c8420ee_37.mode ↔ matched check_7bba3c8420ee_37 e :=
  present_iff check_7bba3c8420ee_37 e
example : tests check_7bba3c8420ee_37 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

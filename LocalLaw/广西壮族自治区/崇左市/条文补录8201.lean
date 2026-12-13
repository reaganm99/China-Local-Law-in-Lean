import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十七条（节选）　有关单位不能按时完成市人民代表大会及其常务委员会立法规划、立法计划确定的起草、提请工作的，应当向常务委员会法制工作机构和有关的专门委员会书面说明原因，
条件与行为同案核对
-/
def check_95b01c94bf01_17 : Rule :=
  ⟨"有关单位不能按时完成市人民代表大会及其常务委员会立法规划、立法计划确定的起草、提请工作", .condition, .duty, "向常务委员会法制工作机构和有关的专门委员会书面说明原因"⟩
theorem rule_95b01c94bf01_17 (e : Evidence) :
    review check_95b01c94bf01_17 e = present check_95b01c94bf01_17.mode ↔ matched check_95b01c94bf01_17 e :=
  present_iff check_95b01c94bf01_17 e
example : tests check_95b01c94bf01_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十二条（节选）　有关的专门委员会审议法规案时，认为需要修改或者废止本市其他地方性法规相关规定的，应当提出处理意见。
条件与行为同案核对
-/
def check_95b01c94bf01_62 : Rule :=
  ⟨"有关的专门委员会审议法规案时，认为需要修改或者废止本市其他地方性法规相关规定", .condition, .duty, "提出处理意见"⟩
theorem rule_95b01c94bf01_62 (e : Evidence) :
    review check_95b01c94bf01_62 e = present check_95b01c94bf01_62.mode ↔ matched check_95b01c94bf01_62 e :=
  present_iff check_95b01c94bf01_62 e
example : tests check_95b01c94bf01_62 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

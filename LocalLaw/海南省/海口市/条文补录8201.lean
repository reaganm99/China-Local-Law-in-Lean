import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第五十二条（节选）　提出质询案的代表过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_7088bbed4a44_52 : Rule :=
  ⟨"提出质询案的代表过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_7088bbed4a44_52 (e : Evidence) :
    review check_7088bbed4a44_52 e = present check_7088bbed4a44_52.mode ↔ matched check_7088bbed4a44_52 e :=
  present_iff check_7088bbed4a44_52 e
example : tests check_7088bbed4a44_52 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十一条（节选）　土地储备机构在实施土地储备时，应当向城乡规划主管部门了解相关用地的规划条件，
参照事件与行动次序核对
-/
def check_bfbbf9ab7d58_41 : Rule :=
  ⟨"土地储备机构在实施土地储备", .during, .duty, "向城乡规划主管部门了解相关用地的规划条件"⟩
theorem rule_bfbbf9ab7d58_41 (e : Evidence) :
    review check_bfbbf9ab7d58_41 e = present check_bfbbf9ab7d58_41.mode ↔ matched check_bfbbf9ab7d58_41 e :=
  present_iff check_bfbbf9ab7d58_41 e
example : tests check_bfbbf9ab7d58_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第十六条（节选）　上级湾长发现下级湾长在履行湾长职责过程中存在拖延、推诿以及其他不作为、乱作为情形的，可以约谈下级湾长，
条件与行为同案核对
-/
def check_cf4085c03796_16 : Rule :=
  ⟨"上级湾长发现下级湾长在履行湾长职责过程中存在拖延、推诿以及其他不作为、乱作为情形", .condition, .option, "约谈下级湾长"⟩
theorem rule_cf4085c03796_16 (e : Evidence) :
    review check_cf4085c03796_16 e = present check_cf4085c03796_16.mode ↔ matched check_cf4085c03796_16 e :=
  present_iff check_cf4085c03796_16 e
example : tests check_cf4085c03796_16 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第二十条（节选）　水行政管理部门在制定年度水量分配方案和调度计划时，应当兼顾湿地生态用水需求，
参照事件与行动次序核对
-/
def check_0ce9a4b9a5e4_20 : Rule :=
  ⟨"水行政管理部门在制定年度水量分配方案和调度计划", .during, .duty, "兼顾湿地生态用水需求"⟩
theorem rule_0ce9a4b9a5e4_20 (e : Evidence) :
    review check_0ce9a4b9a5e4_20 e = present check_0ce9a4b9a5e4_20.mode ↔ matched check_0ce9a4b9a5e4_20 e :=
  present_iff check_0ce9a4b9a5e4_20 e
example : tests check_0ce9a4b9a5e4_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

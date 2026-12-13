import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十一条（节选）　提质询案的常务委员会组成人员过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_bc010170df86_41 : Rule :=
  ⟨"提质询案的常务委员会组成人员过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_bc010170df86_41 (e : Evidence) :
    review check_bc010170df86_41 e = present check_bc010170df86_41.mode ↔ matched check_bc010170df86_41 e :=
  present_iff check_bc010170df86_41 e
example : tests check_bc010170df86_41 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第十五条（节选）　用电检查人员现场检查发现用户有窃电嫌疑的，应当制止和保护现场，
条件与行为同案核对
-/
def check_a2babab9d3f5_15 : Rule :=
  ⟨"用电检查人员现场检查发现用户有窃电嫌疑", .condition, .duty, "制止和保护现场"⟩
theorem rule_a2babab9d3f5_15 (e : Evidence) :
    review check_a2babab9d3f5_15 e = present check_a2babab9d3f5_15.mode ↔ matched check_a2babab9d3f5_15 e :=
  present_iff check_a2babab9d3f5_15 e
example : tests check_a2babab9d3f5_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

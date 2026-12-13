import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十一条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_40a96db71e92_81 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_40a96db71e92_81 (e : Evidence) :
    review check_40a96db71e92_81 e = present check_40a96db71e92_81.mode ↔ matched check_40a96db71e92_81 e :=
  present_iff check_40a96db71e92_81 e
example : tests check_40a96db71e92_81 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十八条（节选）　推动重大项目以及周边地区更新，在重大项目建设时，应当梳理周边地区功能以及配套设施短板，
参照事件与行动次序核对
-/
def check_491eeed24ef3_38 : Rule :=
  ⟨"推动重大项目以及周边地区更新，在重大项目建设", .during, .duty, "梳理周边地区功能以及配套设施短板"⟩
theorem rule_491eeed24ef3_38 (e : Evidence) :
    review check_491eeed24ef3_38 e = present check_491eeed24ef3_38.mode ↔ matched check_491eeed24ef3_38 e :=
  present_iff check_491eeed24ef3_38 e
example : tests check_491eeed24ef3_38 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十七条（节选）　实施公共空间更新改造的，应当统筹绿色空间、滨水空间、慢行系统等，
条件与行为同案核对
-/
def check_bf961083adc0_27 : Rule :=
  ⟨"实施公共空间更新改造", .condition, .duty, "统筹绿色空间、滨水空间、慢行系统等"⟩
theorem rule_bf961083adc0_27 (e : Evidence) :
    review check_bf961083adc0_27 e = present check_bf961083adc0_27.mode ↔ matched check_bf961083adc0_27 e :=
  present_iff check_bf961083adc0_27 e
example : tests check_bf961083adc0_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第二十八条（节选）　推动重点项目以及周边地区更新，在重大项目建设时，应当梳理周边地区功能以及配套设施短板，
参照事件与行动次序核对
-/
def check_bf961083adc0_28 : Rule :=
  ⟨"推动重点项目以及周边地区更新，在重大项目建设", .during, .duty, "梳理周边地区功能以及配套设施短板"⟩
theorem rule_bf961083adc0_28 (e : Evidence) :
    review check_bf961083adc0_28 e = present check_bf961083adc0_28.mode ↔ matched check_bf961083adc0_28 e :=
  present_iff check_bf961083adc0_28 e
example : tests check_bf961083adc0_28 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement

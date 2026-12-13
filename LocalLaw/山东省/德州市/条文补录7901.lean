import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第二十九条（节选）　热用户应当妥善使用和维护用热设施，不得有下列妨碍供用热设施正常运行的行为：（一）擅自在用热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式；（三）擅自排放或者取用供热系统中的热水或者蒸汽；（四）擅自开启入户供热阀门；（五）其他妨碍供用热设施正常运行的行为。
逐项禁止与行为发生核对
-/
def check_43aa2e61ea56_29 : Rule :=
  ⟨"热用户应当妥善使用和维护用热设施，不得有下列妨碍供用热设施正常运行的行为：", .ban, "擅自在用热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式", ["擅自排放或者取用供热系统中的热水或者蒸汽",
   "擅自开启入户供热阀门",
   "其他妨碍供用热设施正常运行的行为"]⟩
theorem rule_43aa2e61ea56_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_43aa2e61ea56_29 s xs = hit check_43aa2e61ea56_29.mode ↔
      s = .yes ∧ xs.length = count check_43aa2e61ea56_29 ∧ witness check_43aa2e61ea56_29.mode ∈ xs :=
  hit_iff check_43aa2e61ea56_29 s xs
example : tests check_43aa2e61ea56_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十七条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_36473c9b213a_67 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_36473c9b213a_67 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_36473c9b213a_67 s xs = hit check_36473c9b213a_67.mode ↔
      s = .yes ∧ xs.length = count check_36473c9b213a_67 ∧ witness check_36473c9b213a_67.mode ∈ xs :=
  hit_iff check_36473c9b213a_67 s xs
example : tests check_36473c9b213a_67 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

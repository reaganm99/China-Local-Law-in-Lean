import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第二十九条（节选）　用户应当妥善使用和维护自有供热设施，并不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、增设散热器；（三）擅自改变用热性质和方式；（四）擅自排放或者取用供热系统的热水；（五）未按照规定交纳热费擅自开启入户供热阀门；（六）其他妨碍供热设施正常运行的行为。
逐项禁止与行为发生核对
-/
def check_48a761f06ac4_29 : Rule :=
  ⟨"用户应当妥善使用和维护自有供热设施，并不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器", ["擅自改变用热性质和方式",
   "擅自排放或者取用供热系统的热水",
   "未按照规定交纳热费擅自开启入户供热阀门",
   "其他妨碍供热设施正常运行的行为"]⟩
theorem rule_48a761f06ac4_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_48a761f06ac4_29 s xs = hit check_48a761f06ac4_29.mode ↔
      s = .yes ∧ xs.length = count check_48a761f06ac4_29 ∧ witness check_48a761f06ac4_29.mode ∈ xs :=
  hit_iff check_48a761f06ac4_29 s xs
example : tests check_48a761f06ac4_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十四条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_a839ff582847_44 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_a839ff582847_44 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a839ff582847_44 s xs = hit check_a839ff582847_44.mode ↔
      s = .yes ∧ xs.length = count check_a839ff582847_44 ∧ witness check_a839ff582847_44.mode ∈ xs :=
  hit_iff check_a839ff582847_44 s xs
example : tests check_a839ff582847_44 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

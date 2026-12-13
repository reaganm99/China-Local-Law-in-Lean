import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三十一条（节选）　热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：（一）擅自在室内供热设施上安装放水阀、排气阀或者换热装置；（二）擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式；（三）擅自排放供热系统的热水；（四）其他妨碍供热设施正常运行的行为。
逐项禁止与行为发生核对
-/
def check_5d7cb166ef77_31 : Rule :=
  ⟨"热用户应当妥善使用和维护自有供热设施，不得有下列妨碍供热设施正常运行的行为：", .ban, "擅自在室内供热设施上安装放水阀、排气阀或者换热装置", "擅自改动供热管道、安装管道泵、增设散热器或者改变用热性质和方式", ["擅自排放供热系统的热水",
   "其他妨碍供热设施正常运行的行为"]⟩
theorem rule_5d7cb166ef77_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5d7cb166ef77_31 s xs = hit check_5d7cb166ef77_31.mode ↔
      s = .yes ∧ xs.length = count check_5d7cb166ef77_31 ∧ witness check_5d7cb166ef77_31.mode ∈ xs :=
  hit_iff check_5d7cb166ef77_31 s xs
example : tests check_5d7cb166ef77_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十三条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会按照本条例规定的有关程序进行解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_de3dc0281809_63 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会按照本条例规定的有关程序进行解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_de3dc0281809_63 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_de3dc0281809_63 s xs = hit check_de3dc0281809_63.mode ↔
      s = .yes ∧ xs.length = count check_de3dc0281809_63 ∧ witness check_de3dc0281809_63.mode ∈ xs :=
  hit_iff check_de3dc0281809_63 s xs
example : tests check_de3dc0281809_63 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第十条（节选）　新建、改建、扩建城区道路，应当符合国家有关技术标准、规范，并遵守下列规定：（一）重点交叉路口设置展宽段；（二）建设无障碍设施；（三）在主干路过街人流、车流相对集中的区域建设人行过街设施；（四）在主干道设置分向隔离护栏和机非隔离护栏。
逐项履行和适用性核对
-/
def check_ab4a4b09ee0a_10 : Rule :=
  ⟨"新建、改建、扩建城区道路，应当符合国家有关技术标准、规范，并遵守下列规定：", .joint, "重点交叉路口设置展宽段", "建设无障碍设施", ["在主干路过街人流、车流相对集中的区域建设人行过街设施",
   "在主干道设置分向隔离护栏和机非隔离护栏"]⟩
theorem rule_ab4a4b09ee0a_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ab4a4b09ee0a_10 s xs = hit check_ab4a4b09ee0a_10.mode ↔
      s = .yes ∧ xs.length = count check_ab4a4b09ee0a_10 ∧ witness check_ab4a4b09ee0a_10.mode ∈ xs :=
  hit_iff check_ab4a4b09ee0a_10 s xs
example : tests check_ab4a4b09ee0a_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

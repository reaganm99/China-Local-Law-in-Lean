import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十四条（节选）　政府建设的农村人居环境治理基础设施可以由乡（镇）人民政府、街道办事处管护或者委托所在村（居）民委员会管护，也可以委托符合条件的单位管护。
两条可选路径核对
-/
def check_2d4b794c1475_14 : Rule := ⟨"政府建设的农村人居环境治理基础设施", "由乡（镇）人民政府、街道办事处管护或者委托所在村（居）民委员会管护", "委托符合条件的单位管护"⟩
theorem rule_2d4b794c1475_14 (e : Evidence) (choice : Selection) :
    review check_2d4b794c1475_14 e choice = .available ↔ fitsOption check_2d4b794c1475_14 e choice :=
  review_iff check_2d4b794c1475_14 e choice
example : tests check_2d4b794c1475_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第二十七条（节选）　经村（居）民会议讨论决定，可以从村集体经济所得收益中提取一定比例用于本村日常卫生保洁，也可以按照谁受益谁付费的原则收取卫生保洁费用。
两条可选路径核对
-/
def check_2d4b794c1475_27 : Rule := ⟨"经村（居）民会议讨论决定，", "从村集体经济所得收益中提取一定比例用于本村日常卫生保洁", "按照谁受益谁付费的原则收取卫生保洁费用"⟩
theorem rule_2d4b794c1475_27 (e : Evidence) (choice : Selection) :
    review check_2d4b794c1475_27 e choice = .available ↔ fitsOption check_2d4b794c1475_27 e choice :=
  review_iff check_2d4b794c1475_27 e choice
example : tests check_2d4b794c1475_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

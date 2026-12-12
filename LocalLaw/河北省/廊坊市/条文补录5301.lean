import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第十条（节选）　依照志愿者注册相关规定，个人可以在志愿服务信息系统平台自行注册，也可以通过志愿服务组织进行注册。
两条可选路径核对
-/
def check_17ad3fe628fc_10 : Rule := ⟨"依照志愿者注册相关规定，个人", "在志愿服务信息系统平台自行注册", "通过志愿服务组织进行注册"⟩
theorem rule_17ad3fe628fc_10 (e : Evidence) (choice : Selection) :
    review check_17ad3fe628fc_10 e choice = .available ↔ fitsOption check_17ad3fe628fc_10 e choice :=
  review_iff check_17ad3fe628fc_10 e choice
example : tests check_17ad3fe628fc_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十七条（节选）　志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，可以通过协商、调解、仲裁等方式解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_17ad3fe628fc_37 : Rule := ⟨"志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，", "通过协商、调解、仲裁等方式解决", "依法向人民法院提起诉讼"⟩
theorem rule_17ad3fe628fc_37 (e : Evidence) (choice : Selection) :
    review check_17ad3fe628fc_37 e choice = .available ↔ fitsOption check_17ad3fe628fc_37 e choice :=
  review_iff check_17ad3fe628fc_37 e choice
example : tests check_17ad3fe628fc_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

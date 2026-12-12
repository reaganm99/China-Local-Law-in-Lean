import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第三十二条（节选）　公益活动组织者、参加者、受益者在公益活动期间发生的纠纷，可以通过协商、调解、仲裁等方式解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_503b1aa3c4d5_32 : Rule := ⟨"公益活动组织者、参加者、受益者在公益活动期间发生的纠纷，", "通过协商、调解、仲裁等方式解决", "依法向人民法院提起诉讼"⟩
theorem rule_503b1aa3c4d5_32 (e : Evidence) (choice : Selection) :
    review check_503b1aa3c4d5_32 e choice = .available ↔ fitsOption check_503b1aa3c4d5_32 e choice :=
  review_iff check_503b1aa3c4d5_32 e choice
example : tests check_503b1aa3c4d5_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

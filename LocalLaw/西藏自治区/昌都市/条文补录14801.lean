import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第三十一条（节选）　当事人对行政处罚不服的，可以依法申请行政复议，也可以直接向人民法院提起行政诉讼。
两条可选路径核对
-/
def check_3f81fb051c07_31 : Rule := ⟨"当事人对行政处罚不服的，", "依法申请行政复议", "直接向人民法院提起行政诉讼"⟩
theorem rule_3f81fb051c07_31 (e : Evidence) (choice : Selection) :
    review check_3f81fb051c07_31 e choice = .available ↔ fitsOption check_3f81fb051c07_31 e choice :=
  review_iff check_3f81fb051c07_31 e choice
example : tests check_3f81fb051c07_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《济南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975d9fdb75c6c
原文节选
第三十二条（节选）　公民有权对不文明行为进行劝阻，可以采取现场拍照等方式向有关部门举报，也可以通过12345市民服务热线举报。
两条可选路径核对
-/
def check_4a785150e67e_32 : Rule := ⟨"公民有权对不文明行为进行劝阻，", "采取现场拍照等方式向有关部门举报", "通过12345市民服务热线举报"⟩
theorem rule_4a785150e67e_32 (e : Evidence) (choice : Selection) :
    review check_4a785150e67e_32 e choice = .available ↔ fitsOption check_4a785150e67e_32 e choice :=
  review_iff check_4a785150e67e_32 e choice
example : tests check_4a785150e67e_32 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

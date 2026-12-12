import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十七条（节选）　二次供水设施运行、维护费用可以计入物业管理服务费，也可以在水价外单列。
两条可选路径核对
-/
def check_62594e7cd1ca_27 : Rule := ⟨"二次供水设施运行、维护费用", "计入物业管理服务费", "在水价外单列"⟩
theorem rule_62594e7cd1ca_27 (e : Evidence) (choice : Selection) :
    review check_62594e7cd1ca_27 e choice = .available ↔ fitsOption check_62594e7cd1ca_27 e choice :=
  review_iff check_62594e7cd1ca_27 e choice
example : tests check_62594e7cd1ca_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十一条（节选）　承租保障性住房的家庭，符合购买保障性住房条件的，可以优先购买其所承租的住房，也可以重新申请轮候购买其他保障性住房。
两条可选路径核对
-/
def check_9e2aeb89dcff_31 : Rule := ⟨"承租保障性住房的家庭，符合购买保障性住房条件的，", "优先购买其所承租的住房", "重新申请轮候购买其他保障性住房"⟩
theorem rule_9e2aeb89dcff_31 (e : Evidence) (choice : Selection) :
    review check_9e2aeb89dcff_31 e choice = .available ↔ fitsOption check_9e2aeb89dcff_31 e choice :=
  review_iff check_9e2aeb89dcff_31 e choice
example : tests check_9e2aeb89dcff_31 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

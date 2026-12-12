import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十四条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，也可以分别表决。
两条可选路径核对
-/
def check_35f278c2ae71_54 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", "合并表决", "分别表决"⟩
theorem rule_35f278c2ae71_54 (e : Evidence) (choice : Selection) :
    review check_35f278c2ae71_54 e choice = .available ↔ fitsOption check_35f278c2ae71_54 e choice :=
  review_iff check_35f278c2ae71_54 e choice
example : tests check_35f278c2ae71_54 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第五十四条（节选）　集体所有土地上的历史建筑和历史文化名镇、历史文化名村和中国传统村落保护范围内的建筑物、构筑物，可以采用保留其原有集体建设用地性质的方式进行流转利用，也可以将集体建设用地征收为国有土地后进行流转。
两条可选路径核对
-/
def check_b939f66f4944_54 : Rule := ⟨"集体所有土地上的历史建筑和历史文化名镇、历史文化名村和中国传统村落保护范围内的建筑物、构筑物，", "采用保留其原有集体建设用地性质的方式进行流转利用", "将集体建设用地征收为国有土地后进行流转"⟩
theorem rule_b939f66f4944_54 (e : Evidence) (choice : Selection) :
    review check_b939f66f4944_54 e choice = .available ↔ fitsOption check_b939f66f4944_54 e choice :=
  review_iff check_b939f66f4944_54 e choice
example : tests check_b939f66f4944_54 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

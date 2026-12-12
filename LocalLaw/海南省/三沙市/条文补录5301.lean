import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十六条（节选）　表决免职案可以逐人表决，也可以合并表决。
两条可选路径核对
-/
def check_6d38f7a3b3a0_16 : Rule := ⟨"表决免职案", "逐人表决", "合并表决"⟩
theorem rule_6d38f7a3b3a0_16 (e : Evidence) (choice : Selection) :
    review check_6d38f7a3b3a0_16 e choice = .available ↔ fitsOption check_6d38f7a3b3a0_16 e choice :=
  review_iff check_6d38f7a3b3a0_16 e choice
example : tests check_6d38f7a3b3a0_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

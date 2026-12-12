import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可以依法申请复议，也可以依法直接向人民法院起诉。
两条可选路径核对
-/
def check_6360480652f7_41 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请复议", "依法直接向人民法院起诉"⟩
theorem rule_6360480652f7_41 (e : Evidence) (choice : Selection) :
    review check_6360480652f7_41 e choice = .available ↔ fitsOption check_6360480652f7_41 e choice :=
  review_iff check_6360480652f7_41 e choice
example : tests check_6360480652f7_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

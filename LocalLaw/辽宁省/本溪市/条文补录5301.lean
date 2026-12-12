import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十五条（节选）　违反本条例第二十二条、第二十三条规定，实施就业歧视或对农村劳动者进城就业设置歧视性限制的，劳动者可以向劳动争议仲裁委员会申请仲裁，也可以向人民法院提起诉讼。
两条可选路径核对
-/
def check_95bc22e31300_45 : Rule := ⟨"违反本条例第二十二条、第二十三条规定，实施就业歧视或对农村劳动者进城就业设置歧视性限制的，劳动者", "向劳动争议仲裁委员会申请仲裁", "向人民法院提起诉讼"⟩
theorem rule_95bc22e31300_45 (e : Evidence) (choice : Selection) :
    review check_95bc22e31300_45 e choice = .available ↔ fitsOption check_95bc22e31300_45 e choice :=
  review_iff check_95bc22e31300_45 e choice
example : tests check_95bc22e31300_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

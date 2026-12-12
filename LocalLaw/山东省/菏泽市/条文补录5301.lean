import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第四十九条（节选）　供用热双方发生供热争议的，可以依据合同约定进行协商，也可以依法申请仲裁或者提起民事诉讼。
两条可选路径核对
-/
def check_bc7809cddabc_49 : Rule := ⟨"供用热双方发生供热争议的，", "依据合同约定进行协商", "依法申请仲裁或者提起民事诉讼"⟩
theorem rule_bc7809cddabc_49 (e : Evidence) (choice : Selection) :
    review check_bc7809cddabc_49 e choice = .available ↔ fitsOption check_bc7809cddabc_49 e choice :=
  review_iff check_bc7809cddabc_49 e choice
example : tests check_bc7809cddabc_49 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

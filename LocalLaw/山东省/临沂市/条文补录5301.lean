import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十七条（节选）　公办养老机构可以自行运营管理，也可以通过招标等方式委托社会组织运营管理。
两条可选路径核对
-/
def check_dfa819ccc36d_37 : Rule := ⟨"公办养老机构", "自行运营管理", "通过招标等方式委托社会组织运营管理"⟩
theorem rule_dfa819ccc36d_37 (e : Evidence) (choice : Selection) :
    review check_dfa819ccc36d_37 e choice = .available ↔ fitsOption check_dfa819ccc36d_37 e choice :=
  review_iff check_dfa819ccc36d_37 e choice
example : tests check_dfa819ccc36d_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

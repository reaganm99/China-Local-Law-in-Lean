import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第九条（节选）　生前决定捐献遗体的具有完全民事行为能力的自然人，或者生前未表示不同意捐献的自然人死亡后，共同决定捐献的配偶、成年子女、父母，可以自己到登记机构办理遗体捐献登记手续，也可以要求登记机构上门办理遗体捐献登记手续。
两条可选路径核对
-/
def check_40e4c52f193b_9 : Rule := ⟨"生前决定捐献遗体的具有完全民事行为能力的自然人，或者生前未表示不同意捐献的自然人死亡后，共同决定捐献的配偶、成年子女、父母，", "自己到登记机构办理遗体捐献登记手续", "要求登记机构上门办理遗体捐献登记手续"⟩
theorem rule_40e4c52f193b_9 (e : Evidence) (choice : Selection) :
    review check_40e4c52f193b_9 e choice = .available ↔ fitsOption check_40e4c52f193b_9 e choice :=
  review_iff check_40e4c52f193b_9 e choice
example : tests check_40e4c52f193b_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

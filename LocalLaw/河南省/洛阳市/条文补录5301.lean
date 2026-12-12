import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十三条（节选）　项目承担单位具备实施条件且在三年内无正当理由未实施的，市、县（市、区）人民政府可以无偿实施，也可以许可他人有偿实施或者无偿实施。
两条可选路径核对
-/
def check_9bd25fc7e989_13 : Rule := ⟨"项目承担单位具备实施条件且在三年内无正当理由未实施的，市、县（市、区）人民政府", "无偿实施", "许可他人有偿实施或者无偿实施"⟩
theorem rule_9bd25fc7e989_13 (e : Evidence) (choice : Selection) :
    review check_9bd25fc7e989_13 e choice = .available ↔ fitsOption check_9bd25fc7e989_13 e choice :=
  review_iff check_9bd25fc7e989_13 e choice
example : tests check_9bd25fc7e989_13 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

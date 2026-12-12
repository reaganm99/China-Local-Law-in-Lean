import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十八条（节选）　教育督导机构可以联合有关部门进行督导，也可以邀请有关专业人员参加督导活动。
两条可选路径核对
-/
def check_841d0bc83b42_18 : Rule := ⟨"教育督导机构", "联合有关部门进行督导", "邀请有关专业人员参加督导活动"⟩
theorem rule_841d0bc83b42_18 (e : Evidence) (choice : Selection) :
    review check_841d0bc83b42_18 e choice = .available ↔ fitsOption check_841d0bc83b42_18 e choice :=
  review_iff check_841d0bc83b42_18 e choice
example : tests check_841d0bc83b42_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

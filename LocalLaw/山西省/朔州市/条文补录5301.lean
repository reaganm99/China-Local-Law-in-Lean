import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第二十三条（节选）　代表可以对代表议案的办理情况进行视察、调研，也可以依法提出询问或者质询。
两条可选路径核对
-/
def check_14f0b318237e_23 : Rule := ⟨"代表", "对代表议案的办理情况进行视察、调研", "依法提出询问或者质询"⟩
theorem rule_14f0b318237e_23 (e : Evidence) (choice : Selection) :
    review check_14f0b318237e_23 e choice = .available ↔ fitsOption check_14f0b318237e_23 e choice :=
  review_iff check_14f0b318237e_23 e choice
example : tests check_14f0b318237e_23 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第四十五条（节选）　人事任免案可以逐人表决，也可以根据情况合并表决。
两条可选路径核对
-/
def check_75b84e53d7f9_45 : Rule := ⟨"人事任免案", "逐人表决", "根据情况合并表决"⟩
theorem rule_75b84e53d7f9_45 (e : Evidence) (choice : Selection) :
    review check_75b84e53d7f9_45 e choice = .available ↔ fitsOption check_75b84e53d7f9_45 e choice :=
  review_iff check_75b84e53d7f9_45 e choice
example : tests check_75b84e53d7f9_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

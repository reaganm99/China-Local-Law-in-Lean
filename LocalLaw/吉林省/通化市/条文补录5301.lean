import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十条（节选）　经市人民代表大会决定，不足的名额的另行选举可以在本次市人民代表大会会议上进行，也可以在下一次市人民代表大会会议上进行。
两条可选路径核对
-/
def check_cad2e06e1f75_40 : Rule := ⟨"经市人民代表大会决定，不足的名额的另行选举", "在本次市人民代表大会会议上进行", "在下一次市人民代表大会会议上进行"⟩
theorem rule_cad2e06e1f75_40 (e : Evidence) (choice : Selection) :
    review check_cad2e06e1f75_40 e choice = .available ↔ fitsOption check_cad2e06e1f75_40 e choice :=
  review_iff check_cad2e06e1f75_40 e choice
example : tests check_cad2e06e1f75_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十九条（节选）　被征收人对市、区人民政府作出的房屋征收决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_bd5c2bb2fe08_19 : Rule := ⟨"被征收人对市、区人民政府作出的房屋征收决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_bd5c2bb2fe08_19 (e : Evidence) (choice : Selection) :
    review check_bd5c2bb2fe08_19 e choice = .available ↔ fitsOption check_bd5c2bb2fe08_19 e choice :=
  review_iff check_bd5c2bb2fe08_19 e choice
example : tests check_bd5c2bb2fe08_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十七条（节选）　被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_bd5c2bb2fe08_47 : Rule := ⟨"被征收人对补偿决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_bd5c2bb2fe08_47 (e : Evidence) (choice : Selection) :
    review check_bd5c2bb2fe08_47 e choice = .available ↔ fitsOption check_bd5c2bb2fe08_47 e choice :=
  review_iff check_bd5c2bb2fe08_47 e choice
example : tests check_bd5c2bb2fe08_47 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

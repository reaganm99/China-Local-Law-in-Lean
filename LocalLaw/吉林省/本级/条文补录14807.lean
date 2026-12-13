import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十一条（节选）　选举乡、民族乡、镇人民代表大会代表，农村可以按照村划分选区，也可以几个村民小组联合划分选区；
两条可选路径核对
-/
def check_b609e7393bec_21 : Rule := ⟨"选举乡、民族乡、镇人民代表大会代表，农村", "按照村划分选区", "几个村民小组联合划分选区"⟩
theorem rule_b609e7393bec_21 (e : Evidence) (choice : Selection) :
    review check_b609e7393bec_21 e choice = .available ↔ fitsOption check_b609e7393bec_21 e choice :=
  review_iff check_b609e7393bec_21 e choice
example : tests check_b609e7393bec_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

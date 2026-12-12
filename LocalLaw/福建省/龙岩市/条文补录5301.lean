import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十七条（节选）　市、县两级人民政府相关主管部门未按照河长或者河长制工作机构的督促期限履行处理或者查处职责，或者未按照规定履行其他职责的，同级河长可以约谈相关主管部门负责人，也可以提请本级总河长约谈该成员单位负责人。
两条可选路径核对
-/
def check_7a4ff55686e5_27 : Rule := ⟨"市、县两级人民政府相关主管部门未按照河长或者河长制工作机构的督促期限履行处理或者查处职责，或者未按照规定履行其他职责的，同级河长", "约谈相关主管部门负责人", "提请本级总河长约谈该成员单位负责人"⟩
theorem rule_7a4ff55686e5_27 (e : Evidence) (choice : Selection) :
    review check_7a4ff55686e5_27 e choice = .available ↔ fitsOption check_7a4ff55686e5_27 e choice :=
  review_iff check_7a4ff55686e5_27 e choice
example : tests check_7a4ff55686e5_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

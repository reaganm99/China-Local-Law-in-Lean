import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第四十七条（节选）　市、县人民政府及其城乡规划主管部门、城市管理综合执法部门应当按照各自职责依法加强对城乡规划的监督检查，
明示办理依据核对
-/
def check_8f1c9dab5d9a_47 : Rule :=
  ⟨"市、县人民政府及其城乡规划主管部门、城市管理综合执法部门应当", false, "按照各自职责", "依法加强对城乡规划的监督检查", .division, false⟩
theorem rule_8f1c9dab5d9a_47 (e : Evidence) :
    review check_8f1c9dab5d9a_47 e = .met ↔ observed check_8f1c9dab5d9a_47 e :=
  met_iff check_8f1c9dab5d9a_47 e
example : tests check_8f1c9dab5d9a_47 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

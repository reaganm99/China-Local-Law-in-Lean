import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十五条（节选）　村庄规划可以按照有关规定预留用于农村村民住宅、乡村公共设施、公益事业建设和产业发展的建设用地机动指标。
可选办理依据核对
-/
def check_598401ebae92_15 : Rule :=
  ⟨"村庄规划可以", true, "按照有关规定", "预留用于农村村民住宅、乡村公共设施、公益事业建设和产业发展的建设用地机动指标", .rules, false⟩
theorem rule_598401ebae92_15 (e : Evidence) :
    review check_598401ebae92_15 e = .met ↔ observed check_598401ebae92_15 e :=
  met_iff check_598401ebae92_15 e
example : tests check_598401ebae92_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

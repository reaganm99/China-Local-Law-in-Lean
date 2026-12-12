import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第三十五条（节选）　市、英德市人民政府农业农村、市场监督管理等主管部门应当按照职责制定并组织实施英德红茶质量安全监测计划，
明示办理依据核对
-/
def check_91177504fb57_35 : Rule :=
  ⟨"市、英德市人民政府农业农村、市场监督管理等主管部门应当", false, "按照职责", "制定并组织实施英德红茶质量安全监测计划", .division, false⟩
theorem rule_91177504fb57_35 (e : Evidence) :
    review check_91177504fb57_35 e = .met ↔ observed check_91177504fb57_35 e :=
  met_iff check_91177504fb57_35 e
example : tests check_91177504fb57_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

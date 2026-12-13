import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三十三条（节选）　因人均土地少、不能保障一户拥有一处宅基地的，县（市、区）人民政府应当采取措施，支持农村集体经济组织或者村民委员会在充分尊重农村村民意愿的基础上通过采取建设农民公寓、农民住宅小区等途径，保障农村村民实现户有所居。
条件与规范方向核对
-/
def check_598401ebae92_33 : Rule :=
  ⟨"因人均土地少、不能保障一户拥有一处宅基地", .condition, "县（市、区）人民政府", .duty, "采取措施，支持农村集体经济组织或者村民委员会在充分尊重农村村民意愿的基础上通过采取建设农民公寓、农民住宅小区等途径，保障农村村民实现户有所居"⟩
theorem rule_598401ebae92_33 (e : Evidence) :
    (review check_598401ebae92_33 e = .missing ∨ review check_598401ebae92_33 e = .prohibited) ↔
    conflict check_598401ebae92_33 e := conflict_iff check_598401ebae92_33 e
example : tests check_598401ebae92_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

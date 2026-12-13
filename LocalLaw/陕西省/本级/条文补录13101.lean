import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第七条（节选）　任何组织和个人对律师、律师事务所在执业活动中的违法违规和违背职业道德、违反执业纪律的行为，有权向司法行政部门或者律师协会投诉、举报。
并列主体的权利行使
-/
def check_90dd1051502b_7 : Rule :=
  ⟨"任何组织和个人对律师、律师事务所在执业活动中的违法违规和违背职业道德、违反执业纪律的行为，", [.organization, .individual], .right, "向司法行政部门或者律师协会投诉、举报"⟩
theorem rule_90dd1051502b_7 (e : Evidence) :
    assess check_90dd1051502b_7 e = judge check_90dd1051502b_7.mode .yes ↔ e.applied check_90dd1051502b_7.context = .yes ∧
      (∃ c ∈ check_90dd1051502b_7.categories, e.identity c = .yes) ∧ e.observed check_90dd1051502b_7.action = .yes :=
  observed_iff check_90dd1051502b_7 e
example : tests check_90dd1051502b_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

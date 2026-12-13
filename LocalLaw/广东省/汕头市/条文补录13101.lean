import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第二十四条（节选）　任何组织和个人均有权向行业主管部门投诉举报防雷市场违法行为，并对行业主管部门及其工作人员的监管行为进行监督。
并列主体的权利行使
-/
def check_07793d49dbc8_24 : Rule :=
  ⟨"任何组织和个人均", [.organization, .individual], .right, "向行业主管部门投诉举报防雷市场违法行为，并对行业主管部门及其工作人员的监管行为进行监督"⟩
theorem rule_07793d49dbc8_24 (e : Evidence) :
    assess check_07793d49dbc8_24 e = judge check_07793d49dbc8_24.mode .yes ↔ e.applied check_07793d49dbc8_24.context = .yes ∧
      (∃ c ∈ check_07793d49dbc8_24.categories, e.identity c = .yes) ∧ e.observed check_07793d49dbc8_24.action = .yes :=
  observed_iff check_07793d49dbc8_24 e
example : tests check_07793d49dbc8_24 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

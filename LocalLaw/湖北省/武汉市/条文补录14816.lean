import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十七条（节选）　公民、法人和其他组织对于国家机关、国有企业事业单位、人民团体和国家工作人员的违法失职行为，有权控告和举报。
并列主体的权利行使
-/
def check_2017ff9a155f_17 : Rule :=
  ⟨"公民、法人和其他组织对于国家机关、国有企业事业单位、人民团体和国家工作人员的违法失职行为，", [.citizen, .legalPerson, .otherOrganization], .right, "控告和举报"⟩
theorem rule_2017ff9a155f_17 (e : Evidence) :
    assess check_2017ff9a155f_17 e = judge check_2017ff9a155f_17.mode .yes ↔ e.applied check_2017ff9a155f_17.context = .yes ∧
      (∃ c ∈ check_2017ff9a155f_17.categories, e.identity c = .yes) ∧ e.observed check_2017ff9a155f_17.action = .yes :=
  observed_iff check_2017ff9a155f_17 e
example : tests check_2017ff9a155f_17 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

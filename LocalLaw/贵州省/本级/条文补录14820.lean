import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第十条（节选）　公民、法人或者其他组织对违反预算法律、法规的行为，有权依法向各级人民代表大会及其常务委员会或者其他有关国家机关进行检举、控告。
并列主体的权利行使
-/
def check_143ab9313683_10 : Rule :=
  ⟨"公民、法人或者其他组织对违反预算法律、法规的行为，", [.citizen, .legalPerson, .otherOrganization], .right, "依法向各级人民代表大会及其常务委员会或者其他有关国家机关进行检举、控告"⟩
theorem rule_143ab9313683_10 (e : Evidence) :
    assess check_143ab9313683_10 e = judge check_143ab9313683_10.mode .yes ↔ e.applied check_143ab9313683_10.context = .yes ∧
      (∃ c ∈ check_143ab9313683_10.categories, e.identity c = .yes) ∧ e.observed check_143ab9313683_10.action = .yes :=
  observed_iff check_143ab9313683_10 e
example : tests check_143ab9313683_10 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

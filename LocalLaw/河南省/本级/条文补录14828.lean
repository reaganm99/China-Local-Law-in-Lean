import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十七条（节选）　任何组织或者个人不得披露未成年人的个人隐私。
并列主体的禁止行为
-/
def check_fdb00678f43a_27 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .ban, "披露未成年人的个人隐私"⟩
theorem rule_fdb00678f43a_27 (e : Evidence) :
    assess check_fdb00678f43a_27 e = judge check_fdb00678f43a_27.mode .yes ↔ e.applied check_fdb00678f43a_27.context = .yes ∧
      (∃ c ∈ check_fdb00678f43a_27.categories, e.identity c = .yes) ∧ e.observed check_fdb00678f43a_27.action = .yes :=
  observed_iff check_fdb00678f43a_27 e
example : tests check_fdb00678f43a_27 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十七条（节选）　任何单位和个人均有权对计量违法行为进行监督和举报。
并列主体的权利行使
-/
def check_12406aee531a_37 : Rule :=
  ⟨"任何单位和个人均", [.unit, .individual], .right, "对计量违法行为进行监督和举报"⟩
theorem rule_12406aee531a_37 (e : Evidence) :
    assess check_12406aee531a_37 e = judge check_12406aee531a_37.mode .yes ↔ e.applied check_12406aee531a_37.context = .yes ∧
      (∃ c ∈ check_12406aee531a_37.categories, e.identity c = .yes) ∧ e.observed check_12406aee531a_37.action = .yes :=
  observed_iff check_12406aee531a_37 e
example : tests check_12406aee531a_37 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第十条（节选）　公民、法人和其他组织对违反非物质文化遗产法律、法规和本条例的行为，有权向县级以上人民政府文化主管部门举报或者投诉。
并列主体的权利行使
-/
def check_29e69fa4323d_10 : Rule :=
  ⟨"公民、法人和其他组织对违反非物质文化遗产法律、法规和本条例的行为，", [.citizen, .legalPerson, .otherOrganization], .right, "向县级以上人民政府文化主管部门举报或者投诉"⟩
theorem rule_29e69fa4323d_10 (e : Evidence) :
    assess check_29e69fa4323d_10 e = judge check_29e69fa4323d_10.mode .yes ↔ e.applied check_29e69fa4323d_10.context = .yes ∧
      (∃ c ∈ check_29e69fa4323d_10.categories, e.identity c = .yes) ∧ e.observed check_29e69fa4323d_10.action = .yes :=
  observed_iff check_29e69fa4323d_10 e
example : tests check_29e69fa4323d_10 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

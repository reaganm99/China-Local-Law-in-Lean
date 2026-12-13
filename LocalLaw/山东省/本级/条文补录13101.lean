import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十一条（节选）　未经法定程序，任何组织和个人不得擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质。
并列主体的禁止行为
-/
def check_04240c5e77a3_21 : Rule :=
  ⟨"未经法定程序，任何组织和个人", [.organization, .individual], .ban, "擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质"⟩
theorem rule_04240c5e77a3_21 (e : Evidence) :
    assess check_04240c5e77a3_21 e = judge check_04240c5e77a3_21.mode .yes ↔ e.applied check_04240c5e77a3_21.context = .yes ∧
      (∃ c ∈ check_04240c5e77a3_21.categories, e.identity c = .yes) ∧ e.observed check_04240c5e77a3_21.action = .yes :=
  observed_iff check_04240c5e77a3_21 e
example : tests check_04240c5e77a3_21 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第七条（节选）　任何组织和个人对违反预算法律、法规和省人民代表大会及其常委会决议、决定的行为，有权向省人民代表大会及其常委会或者省审计、监察部门以及司法部门检举、揭发和控告。
并列主体的权利行使
-/
def check_effea198ecce_7 : Rule :=
  ⟨"任何组织和个人对违反预算法律、法规和省人民代表大会及其常委会决议、决定的行为，", [.organization, .individual], .right, "向省人民代表大会及其常委会或者省审计、监察部门以及司法部门检举、揭发和控告"⟩
theorem rule_effea198ecce_7 (e : Evidence) :
    assess check_effea198ecce_7 e = judge check_effea198ecce_7.mode .yes ↔ e.applied check_effea198ecce_7.context = .yes ∧
      (∃ c ∈ check_effea198ecce_7.categories, e.identity c = .yes) ∧ e.observed check_effea198ecce_7.action = .yes :=
  observed_iff check_effea198ecce_7 e
example : tests check_effea198ecce_7 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

end LocalLaw.Supplement

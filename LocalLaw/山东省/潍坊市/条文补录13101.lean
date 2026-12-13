import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第二十一条（节选）　未经法定程序，任何组织和个人不得擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质。
并列主体的禁止行为
-/
def check_00a3dc253861_21 : Rule :=
  ⟨"未经法定程序，任何组织和个人", [.organization, .individual], .ban, "擅自改变养老服务设施建设用地用途或者依法规划建设、配置的养老服务设施使用性质"⟩
theorem rule_00a3dc253861_21 (e : Evidence) :
    assess check_00a3dc253861_21 e = judge check_00a3dc253861_21.mode .yes ↔ e.applied check_00a3dc253861_21.context = .yes ∧
      (∃ c ∈ check_00a3dc253861_21.categories, e.identity c = .yes) ∧ e.observed check_00a3dc253861_21.action = .yes :=
  observed_iff check_00a3dc253861_21 e
example : tests check_00a3dc253861_21 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement

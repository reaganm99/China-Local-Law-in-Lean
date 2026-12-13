import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十四条（节选）　任何单位和个人不得在涟江水域利用船舶及浮动设施经营餐饮业、娱乐业。
并列主体的禁止行为
-/
def check_045539edf29e_34 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "在涟江水域利用船舶及浮动设施经营餐饮业、娱乐业"⟩
theorem rule_045539edf29e_34 (e : Evidence) :
    assess check_045539edf29e_34 e = judge check_045539edf29e_34.mode .yes ↔ e.applied check_045539edf29e_34.context = .yes ∧
      (∃ c ∈ check_045539edf29e_34.categories, e.identity c = .yes) ∧ e.observed check_045539edf29e_34.action = .yes :=
  observed_iff check_045539edf29e_34 e
example : tests check_045539edf29e_34 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement

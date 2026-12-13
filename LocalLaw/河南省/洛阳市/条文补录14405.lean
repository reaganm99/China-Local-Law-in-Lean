import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十六条（节选）　未经批准，任何单位和个人不得向国外提供文物拓片。
并列主体的禁止行为
-/
def check_12c9344db151_36 : Rule :=
  ⟨"未经批准，任何单位和个人", [.unit, .individual], .ban, "向国外提供文物拓片"⟩
theorem rule_12c9344db151_36 (e : Evidence) :
    assess check_12c9344db151_36 e = judge check_12c9344db151_36.mode .yes ↔ e.applied check_12c9344db151_36.context = .yes ∧
      (∃ c ∈ check_12c9344db151_36.categories, e.identity c = .yes) ∧ e.observed check_12c9344db151_36.action = .yes :=
  observed_iff check_12c9344db151_36 e
example : tests check_12c9344db151_36 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement

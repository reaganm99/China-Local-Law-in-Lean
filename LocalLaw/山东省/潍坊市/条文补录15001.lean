import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第十一条（节选）　任何单位和个人不得污损、破坏或者擅自设置、移动、拆除保护标志。
并列主体的禁止行为
-/
def check_0aed0c475d80_11 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "污损、破坏或者擅自设置、移动、拆除保护标志"⟩
theorem rule_0aed0c475d80_11 (e : Evidence) :
    assess check_0aed0c475d80_11 e = judge check_0aed0c475d80_11.mode .yes ↔ e.applied check_0aed0c475d80_11.context = .yes ∧
      (∃ c ∈ check_0aed0c475d80_11.categories, e.identity c = .yes) ∧ e.observed check_0aed0c475d80_11.action = .yes :=
  observed_iff check_0aed0c475d80_11 e
example : tests check_0aed0c475d80_11 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement

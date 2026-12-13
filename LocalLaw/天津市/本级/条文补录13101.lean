import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第七条（节选）　自然人、法人和非法人组织应当自觉增强知识产权保护意识和自律意识，提高自我保护能力，抵制知识产权违法行为。
并列主体的行为义务
-/
def check_9845eba9a994_7 : Rule :=
  ⟨"自然人、法人和非法人组织", [.naturalPerson, .legalPerson, .unincorporated], .duty, "自觉增强知识产权保护意识和自律意识，提高自我保护能力，抵制知识产权违法行为"⟩
theorem rule_9845eba9a994_7 (e : Evidence) :
    assess check_9845eba9a994_7 e = judge check_9845eba9a994_7.mode .yes ↔ e.applied check_9845eba9a994_7.context = .yes ∧
      (∃ c ∈ check_9845eba9a994_7.categories, e.identity c = .yes) ∧ e.observed check_9845eba9a994_7.action = .yes :=
  observed_iff check_9845eba9a994_7 e
example : tests check_9845eba9a994_7 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement

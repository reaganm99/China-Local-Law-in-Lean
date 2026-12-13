import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第九条（节选）　对在社会信用体系建设工作中做出突出贡献的单位和个人，可以根据国家和自治区有关规定给予奖励。
并列主体的可选行为
-/
def check_c7b050c547da_9 : Rule :=
  ⟨"对在社会信用体系建设工作中做出突出贡献的单位和个人，", [.unit, .individual], .option, "根据国家和自治区有关规定给予奖励"⟩
theorem rule_c7b050c547da_9 (e : Evidence) :
    assess check_c7b050c547da_9 e = judge check_c7b050c547da_9.mode .yes ↔ e.applied check_c7b050c547da_9.context = .yes ∧
      (∃ c ∈ check_c7b050c547da_9.categories, e.identity c = .yes) ∧ e.observed check_c7b050c547da_9.action = .yes :=
  observed_iff check_c7b050c547da_9 e
example : tests check_c7b050c547da_9 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

end LocalLaw.Supplement

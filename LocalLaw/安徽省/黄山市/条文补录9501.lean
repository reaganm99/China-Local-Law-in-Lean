import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第十九条（节选）　实施整体性保护应当以非物质文化遗产为核心，与美丽乡村建设、中国传统村落和历史文化街区保护相结合，保持特定区域的历史风貌和传统文化生态，不得改变与其相互依存的自然景观和人居环境。
对应履行行为与禁止行为
-/
def check_d51081f77de1_19 : Rule :=
  ⟨"实施整体性保护", "以非物质文化遗产为核心，与美丽乡村建设、中国传统村落和历史文化街区保护相结合，保持特定区域的历史风貌和传统文化生态", "改变与其相互依存的自然景观和人居环境"⟩
theorem rule_d51081f77de1_19 (e : Evidence) :
    (review check_d51081f77de1_19 e = .bothMet ↔
      e.scope check_d51081f77de1_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d51081f77de1_19.required = .yes ∧ e.occurred check_d51081f77de1_19.forbidden = .no) ∧
    (review check_d51081f77de1_19 e = .bothFailed ↔
      e.scope check_d51081f77de1_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d51081f77de1_19.required = .no ∧ e.occurred check_d51081f77de1_19.forbidden = .yes) :=
  outcomes check_d51081f77de1_19 e
example : tests check_d51081f77de1_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

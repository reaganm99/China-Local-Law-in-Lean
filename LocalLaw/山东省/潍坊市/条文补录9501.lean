import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十三条（节选）　青州古城应当整体保护，保持传统格局、历史风貌和空间尺度，不得改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_b4d17d614b45_13 : Rule :=
  ⟨"青州古城", "整体保护，保持传统格局、历史风貌和空间尺度", "改变与其相互依存的自然景观和环境"⟩
theorem rule_b4d17d614b45_13 (e : Evidence) :
    (review check_b4d17d614b45_13 e = .bothMet ↔
      e.scope check_b4d17d614b45_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b4d17d614b45_13.required = .yes ∧ e.occurred check_b4d17d614b45_13.forbidden = .no) ∧
    (review check_b4d17d614b45_13 e = .bothFailed ↔
      e.scope check_b4d17d614b45_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b4d17d614b45_13.required = .no ∧ e.occurred check_b4d17d614b45_13.forbidden = .yes) :=
  outcomes check_b4d17d614b45_13 e
example : tests check_b4d17d614b45_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《潍坊市青州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140
原文节选
第十四条（节选）　青州古城内所有建设活动应当遵守有关法律法规的规定，符合青州历史文化名城保护规划和历史文化街区保护规划，不得突破相关规划确定的控制性指标。
对应履行行为与禁止行为
-/
def check_b4d17d614b45_14 : Rule :=
  ⟨"青州古城内所有建设活动", "遵守有关法律法规的规定，符合青州历史文化名城保护规划和历史文化街区保护规划", "突破相关规划确定的控制性指标"⟩
theorem rule_b4d17d614b45_14 (e : Evidence) :
    (review check_b4d17d614b45_14 e = .bothMet ↔
      e.scope check_b4d17d614b45_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b4d17d614b45_14.required = .yes ∧ e.occurred check_b4d17d614b45_14.forbidden = .no) ∧
    (review check_b4d17d614b45_14 e = .bothFailed ↔
      e.scope check_b4d17d614b45_14.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b4d17d614b45_14.required = .no ∧ e.occurred check_b4d17d614b45_14.forbidden = .yes) :=
  outcomes check_b4d17d614b45_14 e
example : tests check_b4d17d614b45_14 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

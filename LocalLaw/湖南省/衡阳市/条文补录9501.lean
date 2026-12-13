import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第九条（节选）　风光带控制区应当突出绿化和生态休闲功能，除必要的基础设施和公益设施外，不得实施其他项目建设。
对应履行行为与禁止行为
-/
def check_0208da6facf8_9 : Rule :=
  ⟨"风光带控制区", "突出绿化和生态休闲功能，除必要的基础设施和公益设施外", "实施其他项目建设"⟩
theorem rule_0208da6facf8_9 (e : Evidence) :
    (review check_0208da6facf8_9 e = .bothMet ↔
      e.scope check_0208da6facf8_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0208da6facf8_9.required = .yes ∧ e.occurred check_0208da6facf8_9.forbidden = .no) ∧
    (review check_0208da6facf8_9 e = .bothFailed ↔
      e.scope check_0208da6facf8_9.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0208da6facf8_9.required = .no ∧ e.occurred check_0208da6facf8_9.forbidden = .yes) :=
  outcomes check_0208da6facf8_9 e
example : tests check_0208da6facf8_9 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第八条（节选）　历史城区、历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落应当整体保护，保持传统格局、历史风貌和空间尺度，不得擅自改变与其相互依存的自然景观和历史环境要素。
对应履行行为与禁止行为
-/
def check_691de0cbc7a1_8 : Rule :=
  ⟨"历史城区、历史文化街区、历史地段、历史建筑、历史文化名镇、历史文化名村、传统村落", "整体保护，保持传统格局、历史风貌和空间尺度", "擅自改变与其相互依存的自然景观和历史环境要素"⟩
theorem rule_691de0cbc7a1_8 (e : Evidence) :
    (review check_691de0cbc7a1_8 e = .bothMet ↔
      e.scope check_691de0cbc7a1_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_691de0cbc7a1_8.required = .yes ∧ e.occurred check_691de0cbc7a1_8.forbidden = .no) ∧
    (review check_691de0cbc7a1_8 e = .bothFailed ↔
      e.scope check_691de0cbc7a1_8.context = .yes ∧ e.linked = .yes ∧
      e.performed check_691de0cbc7a1_8.required = .no ∧ e.occurred check_691de0cbc7a1_8.forbidden = .yes) :=
  outcomes check_691de0cbc7a1_8 e
example : tests check_691de0cbc7a1_8 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

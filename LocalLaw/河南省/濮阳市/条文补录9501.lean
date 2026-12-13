import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第二十条（节选）　历史建筑保护范围内新建、改建、扩建的建筑，应当在高度、体量、立面、材料、色彩、功能等方面与历史建筑相协调，不得影响历史建筑风貌的展示。
对应履行行为与禁止行为
-/
def check_453af2a7422d_20 : Rule :=
  ⟨"历史建筑保护范围内新建、改建、扩建的建筑，", "在高度、体量、立面、材料、色彩、功能等方面与历史建筑相协调", "影响历史建筑风貌的展示"⟩
theorem rule_453af2a7422d_20 (e : Evidence) :
    (review check_453af2a7422d_20 e = .bothMet ↔
      e.scope check_453af2a7422d_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_453af2a7422d_20.required = .yes ∧ e.occurred check_453af2a7422d_20.forbidden = .no) ∧
    (review check_453af2a7422d_20 e = .bothFailed ↔
      e.scope check_453af2a7422d_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_453af2a7422d_20.required = .no ∧ e.occurred check_453af2a7422d_20.forbidden = .yes) :=
  outcomes check_453af2a7422d_20 e
example : tests check_453af2a7422d_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十九条（节选）　具备稳定热源的集中供热区域和联片采暖区域内的热力用户，应当使用集中供应的热源，不得新建、扩建分散的燃煤供热锅炉。
对应履行行为与禁止行为
-/
def check_2a5cc839d0b2_19 : Rule :=
  ⟨"具备稳定热源的集中供热区域和联片采暖区域内的热力用户，", "使用集中供应的热源", "新建、扩建分散的燃煤供热锅炉"⟩
theorem rule_2a5cc839d0b2_19 (e : Evidence) :
    (review check_2a5cc839d0b2_19 e = .bothMet ↔
      e.scope check_2a5cc839d0b2_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2a5cc839d0b2_19.required = .yes ∧ e.occurred check_2a5cc839d0b2_19.forbidden = .no) ∧
    (review check_2a5cc839d0b2_19 e = .bothFailed ↔
      e.scope check_2a5cc839d0b2_19.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2a5cc839d0b2_19.required = .no ∧ e.occurred check_2a5cc839d0b2_19.forbidden = .yes) :=
  outcomes check_2a5cc839d0b2_19 e
example : tests check_2a5cc839d0b2_19 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

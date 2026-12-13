import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第二十九条（节选）　在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围内进行改建活动以及在建设控制地带内进行新建、扩建、改建活动的，应当符合保护规划或者保护措施确定的建设控制要求，在高度、体量、色彩等方面与历史风貌相协调，不得破坏传统格局和历史风貌。
对应履行行为与禁止行为
-/
def check_f9130055c8cc_29 : Rule :=
  ⟨"在历史文化名镇、历史文化名村、历史文化街区、历史风貌区、传统村落和历史建筑的核心保护范围内进行改建活动以及在建设控制地带内进行新建、扩建、改建活动的，", "符合保护规划或者保护措施确定的建设控制要求，在高度、体量、色彩等方面与历史风貌相协调", "破坏传统格局和历史风貌"⟩
theorem rule_f9130055c8cc_29 (e : Evidence) :
    (review check_f9130055c8cc_29 e = .bothMet ↔
      e.scope check_f9130055c8cc_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f9130055c8cc_29.required = .yes ∧ e.occurred check_f9130055c8cc_29.forbidden = .no) ∧
    (review check_f9130055c8cc_29 e = .bothFailed ↔
      e.scope check_f9130055c8cc_29.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f9130055c8cc_29.required = .no ∧ e.occurred check_f9130055c8cc_29.forbidden = .yes) :=
  outcomes check_f9130055c8cc_29 e
example : tests check_f9130055c8cc_29 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第五十二条（节选）　流溪河干支流两岸、源头区和水库保护范围内的林地和林地上的森林应当划定为生态公益林，作为水源涵养林和水土保持林予以保护，除进行抚育和更新性质的采伐外，不得采伐。
对应履行行为与禁止行为
-/
def check_d74ff28c1361_52 : Rule :=
  ⟨"流溪河干支流两岸、源头区和水库保护范围内的林地和林地上的森林", "划定为生态公益林，作为水源涵养林和水土保持林予以保护，除进行抚育和更新性质的采伐外", "采伐"⟩
theorem rule_d74ff28c1361_52 (e : Evidence) :
    (review check_d74ff28c1361_52 e = .bothMet ↔
      e.scope check_d74ff28c1361_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d74ff28c1361_52.required = .yes ∧ e.occurred check_d74ff28c1361_52.forbidden = .no) ∧
    (review check_d74ff28c1361_52 e = .bothFailed ↔
      e.scope check_d74ff28c1361_52.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d74ff28c1361_52.required = .no ∧ e.occurred check_d74ff28c1361_52.forbidden = .yes) :=
  outcomes check_d74ff28c1361_52 e
example : tests check_d74ff28c1361_52 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

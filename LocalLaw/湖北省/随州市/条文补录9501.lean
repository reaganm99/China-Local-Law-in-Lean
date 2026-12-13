import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《随州市住宅小区物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb
原文节选
第三十四条（节选）　物业服务合同终止的，原物业服务人应当在约定期限或者合理期限内退出住宅小区，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况，不得以物业服务的债权债务纠纷未解决、业主欠交物业费、物业权属存在争议等为由拒绝退出住宅小区。
对应履行行为与禁止行为
-/
def check_9f9e3262f5df_34 : Rule :=
  ⟨"物业服务合同终止的，原物业服务人", "在约定期限或者合理期限内退出住宅小区，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会、决定自行管理的业主或者其指定的人，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况", "以物业服务的债权债务纠纷未解决、业主欠交物业费、物业权属存在争议等为由拒绝退出住宅小区"⟩
theorem rule_9f9e3262f5df_34 (e : Evidence) :
    (review check_9f9e3262f5df_34 e = .bothMet ↔
      e.scope check_9f9e3262f5df_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9f9e3262f5df_34.required = .yes ∧ e.occurred check_9f9e3262f5df_34.forbidden = .no) ∧
    (review check_9f9e3262f5df_34 e = .bothFailed ↔
      e.scope check_9f9e3262f5df_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9f9e3262f5df_34.required = .no ∧ e.occurred check_9f9e3262f5df_34.forbidden = .yes) :=
  outcomes check_9f9e3262f5df_34 e
example : tests check_9f9e3262f5df_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

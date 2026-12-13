import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第三十九条（节选）　物业服务合同终止的，原物业服务人应当在约定期限或者合理期限内退出住宅小区，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会或者决定自行管理的业主，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况，不得以物业服务的债权债务纠纷未解决、业主欠交物业费、物业权属存在争议等为由拒绝退出物业区域。
对应履行行为与禁止行为
-/
def check_2c1429b4073b_39 : Rule :=
  ⟨"物业服务合同终止的，原物业服务人", "在约定期限或者合理期限内退出住宅小区，将物业服务用房、相关设施、物业服务所必需的相关资料等交还给业主委员会或者决定自行管理的业主，配合新物业服务人做好交接工作，并如实告知物业的使用和管理状况", "以物业服务的债权债务纠纷未解决、业主欠交物业费、物业权属存在争议等为由拒绝退出物业区域"⟩
theorem rule_2c1429b4073b_39 (e : Evidence) :
    (review check_2c1429b4073b_39 e = .bothMet ↔
      e.scope check_2c1429b4073b_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2c1429b4073b_39.required = .yes ∧ e.occurred check_2c1429b4073b_39.forbidden = .no) ∧
    (review check_2c1429b4073b_39 e = .bothFailed ↔
      e.scope check_2c1429b4073b_39.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2c1429b4073b_39.required = .no ∧ e.occurred check_2c1429b4073b_39.forbidden = .yes) :=
  outcomes check_2c1429b4073b_39 e
example : tests check_2c1429b4073b_39 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

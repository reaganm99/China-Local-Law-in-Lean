import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第二十五条（节选）　建设工程规划许可的配套服务设施，应当与住宅建筑同步建设、同步验收、同步交付使用，且不得挪作他用。
对应履行行为与禁止行为
-/
def check_06f1855bafa6_25 : Rule :=
  ⟨"建设工程规划许可的配套服务设施，", "与住宅建筑同步建设、同步验收、同步交付使用", "挪作他用"⟩
theorem rule_06f1855bafa6_25 (e : Evidence) :
    (review check_06f1855bafa6_25 e = .bothMet ↔
      e.scope check_06f1855bafa6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_06f1855bafa6_25.required = .yes ∧ e.occurred check_06f1855bafa6_25.forbidden = .no) ∧
    (review check_06f1855bafa6_25 e = .bothFailed ↔
      e.scope check_06f1855bafa6_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_06f1855bafa6_25.required = .no ∧ e.occurred check_06f1855bafa6_25.forbidden = .yes) :=
  outcomes check_06f1855bafa6_25 e
example : tests check_06f1855bafa6_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第十八条（节选）　土地行政主管部门所收取的土地闲置费，应当纳入同级财政管理，专款专用，不得挪作他用。
对应履行行为与禁止行为
-/
def check_ec16154cc421_18 : Rule :=
  ⟨"土地行政主管部门所收取的土地闲置费，", "纳入同级财政管理，专款专用", "挪作他用"⟩
theorem rule_ec16154cc421_18 (e : Evidence) :
    (review check_ec16154cc421_18 e = .bothMet ↔
      e.scope check_ec16154cc421_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ec16154cc421_18.required = .yes ∧ e.occurred check_ec16154cc421_18.forbidden = .no) ∧
    (review check_ec16154cc421_18 e = .bothFailed ↔
      e.scope check_ec16154cc421_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_ec16154cc421_18.required = .no ∧ e.occurred check_ec16154cc421_18.forbidden = .yes) :=
  outcomes check_ec16154cc421_18 e
example : tests check_ec16154cc421_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

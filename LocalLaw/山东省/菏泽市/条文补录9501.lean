import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十一条（节选）　中介服务机构应当明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开，不得出具虚假证明或者报告。
对应履行行为与禁止行为
-/
def check_0a599f01b7f1_21 : Rule :=
  ⟨"中介服务机构", "明确办理法定行政审批中介服务的条件、流程、时限、收费标准，并向社会公开", "出具虚假证明或者报告"⟩
theorem rule_0a599f01b7f1_21 (e : Evidence) :
    (review check_0a599f01b7f1_21 e = .bothMet ↔
      e.scope check_0a599f01b7f1_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0a599f01b7f1_21.required = .yes ∧ e.occurred check_0a599f01b7f1_21.forbidden = .no) ∧
    (review check_0a599f01b7f1_21 e = .bothFailed ↔
      e.scope check_0a599f01b7f1_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0a599f01b7f1_21.required = .no ∧ e.occurred check_0a599f01b7f1_21.forbidden = .yes) :=
  outcomes check_0a599f01b7f1_21 e
example : tests check_0a599f01b7f1_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第二十四条（节选）　建设单位和个人在城乡规划确定的建设用地范围内进行建设活动，应当按照城乡规划主管部门公布的行政许可申请条件和要求，申请规划行政许可，不得以提供虚假材料或者以其他非法手段获得规划行政许可。
对应履行行为与禁止行为
-/
def check_9565b474d907_24 : Rule :=
  ⟨"建设单位和个人在城乡规划确定的建设用地范围内进行建设活动，", "按照城乡规划主管部门公布的行政许可申请条件和要求，申请规划行政许可", "以提供虚假材料或者以其他非法手段获得规划行政许可"⟩
theorem rule_9565b474d907_24 (e : Evidence) :
    (review check_9565b474d907_24 e = .bothMet ↔
      e.scope check_9565b474d907_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9565b474d907_24.required = .yes ∧ e.occurred check_9565b474d907_24.forbidden = .no) ∧
    (review check_9565b474d907_24 e = .bothFailed ↔
      e.scope check_9565b474d907_24.context = .yes ∧ e.linked = .yes ∧
      e.performed check_9565b474d907_24.required = .no ∧ e.occurred check_9565b474d907_24.forbidden = .yes) :=
  outcomes check_9565b474d907_24 e
example : tests check_9565b474d907_24 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第四十六条（节选）　从事道路旅游客运的经营者及其驾驶人员应当按照承运合同和约定的旅游行程计划提供客运服务，不得擅自变更、终止客运服务。
对应履行行为与禁止行为
-/
def check_03816d55ea45_46 : Rule :=
  ⟨"从事道路旅游客运的经营者及其驾驶人员", "按照承运合同和约定的旅游行程计划提供客运服务", "擅自变更、终止客运服务"⟩
theorem rule_03816d55ea45_46 (e : Evidence) :
    (review check_03816d55ea45_46 e = .bothMet ↔
      e.scope check_03816d55ea45_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_03816d55ea45_46.required = .yes ∧ e.occurred check_03816d55ea45_46.forbidden = .no) ∧
    (review check_03816d55ea45_46 e = .bothFailed ↔
      e.scope check_03816d55ea45_46.context = .yes ∧ e.linked = .yes ∧
      e.performed check_03816d55ea45_46.required = .no ∧ e.occurred check_03816d55ea45_46.forbidden = .yes) :=
  outcomes check_03816d55ea45_46 e
example : tests check_03816d55ea45_46 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第四十四条（节选）　物业服务用房应当独立成套，属于物业管理区域内的全体业主所有，不得擅自改变用途。
对应履行行为与禁止行为
-/
def check_2b7f3803d975_44 : Rule :=
  ⟨"物业服务用房", "独立成套，属于物业管理区域内的全体业主所有", "擅自改变用途"⟩
theorem rule_2b7f3803d975_44 (e : Evidence) :
    (review check_2b7f3803d975_44 e = .bothMet ↔
      e.scope check_2b7f3803d975_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b7f3803d975_44.required = .yes ∧ e.occurred check_2b7f3803d975_44.forbidden = .no) ∧
    (review check_2b7f3803d975_44 e = .bothFailed ↔
      e.scope check_2b7f3803d975_44.context = .yes ∧ e.linked = .yes ∧
      e.performed check_2b7f3803d975_44.required = .no ∧ e.occurred check_2b7f3803d975_44.forbidden = .yes) :=
  outcomes check_2b7f3803d975_44 e
example : tests check_2b7f3803d975_44 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第二十五条（节选）　设列严重失信主体名单的领域，应当以法律、法规或者国家有关规定为依据，不得擅自增加或者扩展。
对应履行行为与禁止行为
-/
def check_0c87d3256e78_25 : Rule :=
  ⟨"设列严重失信主体名单的领域，", "以法律、法规或者国家有关规定为依据", "擅自增加或者扩展"⟩
theorem rule_0c87d3256e78_25 (e : Evidence) :
    (review check_0c87d3256e78_25 e = .bothMet ↔
      e.scope check_0c87d3256e78_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c87d3256e78_25.required = .yes ∧ e.occurred check_0c87d3256e78_25.forbidden = .no) ∧
    (review check_0c87d3256e78_25 e = .bothFailed ↔
      e.scope check_0c87d3256e78_25.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0c87d3256e78_25.required = .no ∧ e.occurred check_0c87d3256e78_25.forbidden = .yes) :=
  outcomes check_0c87d3256e78_25 e
example : tests check_0c87d3256e78_25 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

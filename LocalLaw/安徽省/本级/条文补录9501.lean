import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第十一条（节选）　动用地下水储备，应当优先保障城乡居民生活用水，合理安排生产用水，按照动用地下水储备预案实施，不得随意更改用水目的、扩大供水范围。
对应履行行为与禁止行为
-/
def check_49950c55d872_11 : Rule :=
  ⟨"动用地下水储备，", "优先保障城乡居民生活用水，合理安排生产用水，按照动用地下水储备预案实施", "随意更改用水目的、扩大供水范围"⟩
theorem rule_49950c55d872_11 (e : Evidence) :
    (review check_49950c55d872_11 e = .bothMet ↔
      e.scope check_49950c55d872_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_49950c55d872_11.required = .yes ∧ e.occurred check_49950c55d872_11.forbidden = .no) ∧
    (review check_49950c55d872_11 e = .bothFailed ↔
      e.scope check_49950c55d872_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_49950c55d872_11.required = .no ∧ e.occurred check_49950c55d872_11.forbidden = .yes) :=
  outcomes check_49950c55d872_11 e
example : tests check_49950c55d872_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十四条（节选）　通行时应当迅速通过，不得滞留。
对应履行行为与禁止行为
-/
def check_aef7a980b8d3_34 : Rule :=
  ⟨"通行时", "迅速通过", "滞留"⟩
theorem rule_aef7a980b8d3_34 (e : Evidence) :
    (review check_aef7a980b8d3_34 e = .bothMet ↔
      e.scope check_aef7a980b8d3_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aef7a980b8d3_34.required = .yes ∧ e.occurred check_aef7a980b8d3_34.forbidden = .no) ∧
    (review check_aef7a980b8d3_34 e = .bothFailed ↔
      e.scope check_aef7a980b8d3_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_aef7a980b8d3_34.required = .no ∧ e.occurred check_aef7a980b8d3_34.forbidden = .yes) :=
  outcomes check_aef7a980b8d3_34 e
example : tests check_aef7a980b8d3_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第四条（节选）　开发、利用和调节、调度淮河流域水资源，应当统筹规划，维持河流的合理流量和湖泊、水库以及地下水体的合理水位，维护水体的自然净化能力和生态功能，不得降低原有水体的水质。
对应履行行为与禁止行为
-/
def check_4cf22a455649_4 : Rule :=
  ⟨"开发、利用和调节、调度淮河流域水资源，", "统筹规划，维持河流的合理流量和湖泊、水库以及地下水体的合理水位，维护水体的自然净化能力和生态功能", "降低原有水体的水质"⟩
theorem rule_4cf22a455649_4 (e : Evidence) :
    (review check_4cf22a455649_4 e = .bothMet ↔
      e.scope check_4cf22a455649_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4cf22a455649_4.required = .yes ∧ e.occurred check_4cf22a455649_4.forbidden = .no) ∧
    (review check_4cf22a455649_4 e = .bothFailed ↔
      e.scope check_4cf22a455649_4.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4cf22a455649_4.required = .no ∧ e.occurred check_4cf22a455649_4.forbidden = .yes) :=
  outcomes check_4cf22a455649_4 e
example : tests check_4cf22a455649_4 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第二十一条（节选）　驾驶电动自行车上道路行驶，应当在指定位置悬挂号牌或者临时通行标识，并保持清晰、完整，不得故意遮挡、污损。
对应履行行为与禁止行为
-/
def check_8b0b2a698710_21 : Rule :=
  ⟨"驾驶电动自行车上道路行驶，", "在指定位置悬挂号牌或者临时通行标识，并保持清晰、完整", "故意遮挡、污损"⟩
theorem rule_8b0b2a698710_21 (e : Evidence) :
    (review check_8b0b2a698710_21 e = .bothMet ↔
      e.scope check_8b0b2a698710_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8b0b2a698710_21.required = .yes ∧ e.occurred check_8b0b2a698710_21.forbidden = .no) ∧
    (review check_8b0b2a698710_21 e = .bothFailed ↔
      e.scope check_8b0b2a698710_21.context = .yes ∧ e.linked = .yes ∧
      e.performed check_8b0b2a698710_21.required = .no ∧ e.occurred check_8b0b2a698710_21.forbidden = .yes) :=
  outcomes check_8b0b2a698710_21 e
example : tests check_8b0b2a698710_21 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《安徽省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5be6124d5
原文节选
第二十条（节选）　财政部门进行监督检查时，监督对象应当配合，如实回答询问，提供与监督事项有关的文件资料、会计资料、电子数据等，不得拒绝、阻挠、拖延。
对应履行行为与禁止行为
-/
def check_76ddd516d4d6_20 : Rule :=
  ⟨"财政部门进行监督检查时，监督对象", "配合，如实回答询问，提供与监督事项有关的文件资料、会计资料、电子数据等", "拒绝、阻挠、拖延"⟩
theorem rule_76ddd516d4d6_20 (e : Evidence) :
    (review check_76ddd516d4d6_20 e = .bothMet ↔
      e.scope check_76ddd516d4d6_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_76ddd516d4d6_20.required = .yes ∧ e.occurred check_76ddd516d4d6_20.forbidden = .no) ∧
    (review check_76ddd516d4d6_20 e = .bothFailed ↔
      e.scope check_76ddd516d4d6_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_76ddd516d4d6_20.required = .no ∧ e.occurred check_76ddd516d4d6_20.forbidden = .yes) :=
  outcomes check_76ddd516d4d6_20 e
example : tests check_76ddd516d4d6_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

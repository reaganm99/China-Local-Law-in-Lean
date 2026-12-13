import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第三十四条（节选）　公众在使用公共文化设施时，应当遵守公共秩序和文明行为规范，爱护公共设施，不得损坏公共设施设备和物品。
对应履行行为与禁止行为
-/
def check_70b7445c1a91_34 : Rule :=
  ⟨"公众在使用公共文化设施时，", "遵守公共秩序和文明行为规范，爱护公共设施", "损坏公共设施设备和物品"⟩
theorem rule_70b7445c1a91_34 (e : Evidence) :
    (review check_70b7445c1a91_34 e = .bothMet ↔
      e.scope check_70b7445c1a91_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_70b7445c1a91_34.required = .yes ∧ e.occurred check_70b7445c1a91_34.forbidden = .no) ∧
    (review check_70b7445c1a91_34 e = .bothFailed ↔
      e.scope check_70b7445c1a91_34.context = .yes ∧ e.linked = .yes ∧
      e.performed check_70b7445c1a91_34.required = .no ∧ e.occurred check_70b7445c1a91_34.forbidden = .yes) :=
  outcomes check_70b7445c1a91_34 e
example : tests check_70b7445c1a91_34 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十三条（节选）　执法机关履行监督检查职责时，有关单位和人员应当积极配合，如实报告相关情况，提供必要资料，不得以任何方式或者手段妨碍和阻挠。
对应履行行为与禁止行为
-/
def check_6265f046b122_63 : Rule :=
  ⟨"执法机关履行监督检查职责时，有关单位和人员", "积极配合，如实报告相关情况，提供必要资料", "以任何方式或者手段妨碍和阻挠"⟩
theorem rule_6265f046b122_63 (e : Evidence) :
    (review check_6265f046b122_63 e = .bothMet ↔
      e.scope check_6265f046b122_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6265f046b122_63.required = .yes ∧ e.occurred check_6265f046b122_63.forbidden = .no) ∧
    (review check_6265f046b122_63 e = .bothFailed ↔
      e.scope check_6265f046b122_63.context = .yes ∧ e.linked = .yes ∧
      e.performed check_6265f046b122_63.required = .no ∧ e.occurred check_6265f046b122_63.forbidden = .yes) :=
  outcomes check_6265f046b122_63 e
example : tests check_6265f046b122_63 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十八条（节选）　合同中应当约定女职工的岗位、劳动报酬、劳动安全卫生、社会保险等事项，不得含有限制女职工结婚、生育等歧视性内容。
对应履行行为与禁止行为
-/
def check_608c67bfe4b5_18 : Rule :=
  ⟨"合同中", "约定女职工的岗位、劳动报酬、劳动安全卫生、社会保险等事项", "含有限制女职工结婚、生育等歧视性内容"⟩
theorem rule_608c67bfe4b5_18 (e : Evidence) :
    (review check_608c67bfe4b5_18 e = .bothMet ↔
      e.scope check_608c67bfe4b5_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_608c67bfe4b5_18.required = .yes ∧ e.occurred check_608c67bfe4b5_18.forbidden = .no) ∧
    (review check_608c67bfe4b5_18 e = .bothFailed ↔
      e.scope check_608c67bfe4b5_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_608c67bfe4b5_18.required = .no ∧ e.occurred check_608c67bfe4b5_18.forbidden = .yes) :=
  outcomes check_608c67bfe4b5_18 e
example : tests check_608c67bfe4b5_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十二条（节选）　掉头时应当提前进入导向车道或者在距掉头地点150米至50米处驶入最左侧车道，并不得妨碍行人和其他车辆正常通行。
对应履行行为与禁止行为
-/
def check_b63be49b9f98_42 : Rule :=
  ⟨"掉头时", "提前进入导向车道或者在距掉头地点150米至50米处驶入最左侧车道", "妨碍行人和其他车辆正常通行"⟩
theorem rule_b63be49b9f98_42 (e : Evidence) :
    (review check_b63be49b9f98_42 e = .bothMet ↔
      e.scope check_b63be49b9f98_42.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b63be49b9f98_42.required = .yes ∧ e.occurred check_b63be49b9f98_42.forbidden = .no) ∧
    (review check_b63be49b9f98_42 e = .bothFailed ↔
      e.scope check_b63be49b9f98_42.context = .yes ∧ e.linked = .yes ∧
      e.performed check_b63be49b9f98_42.required = .no ∧ e.occurred check_b63be49b9f98_42.forbidden = .yes) :=
  outcomes check_b63be49b9f98_42 e
example : tests check_b63be49b9f98_42 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十八条（节选）　旅行社应当按照导游任务内容全额支付团队旅游的接待和服务费用，不得要求导游垫付接待和服务费用或者向导游收取费用。
对应履行行为与禁止行为
-/
def check_4c578a87a59e_28 : Rule :=
  ⟨"旅行社", "按照导游任务内容全额支付团队旅游的接待和服务费用", "要求导游垫付接待和服务费用或者向导游收取费用"⟩
theorem rule_4c578a87a59e_28 (e : Evidence) :
    (review check_4c578a87a59e_28 e = .bothMet ↔
      e.scope check_4c578a87a59e_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4c578a87a59e_28.required = .yes ∧ e.occurred check_4c578a87a59e_28.forbidden = .no) ∧
    (review check_4c578a87a59e_28 e = .bothFailed ↔
      e.scope check_4c578a87a59e_28.context = .yes ∧ e.linked = .yes ∧
      e.performed check_4c578a87a59e_28.required = .no ∧ e.occurred check_4c578a87a59e_28.forbidden = .yes) :=
  outcomes check_4c578a87a59e_28 e
example : tests check_4c578a87a59e_28 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第十条（节选）　车辆、信号、电梯、供电、轨道、轨枕和其他涉及运营安全的设备、设施，应当符合运营安全标准规范及网络化运营需求，不得使用不符合标准的设备、设施。
对应履行行为与禁止行为
-/
def check_74c873796ae2_10 : Rule :=
  ⟨"车辆、信号、电梯、供电、轨道、轨枕和其他涉及运营安全的设备、设施，", "符合运营安全标准规范及网络化运营需求", "使用不符合标准的设备、设施"⟩
theorem rule_74c873796ae2_10 (e : Evidence) :
    (review check_74c873796ae2_10 e = .bothMet ↔
      e.scope check_74c873796ae2_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_74c873796ae2_10.required = .yes ∧ e.occurred check_74c873796ae2_10.forbidden = .no) ∧
    (review check_74c873796ae2_10 e = .bothFailed ↔
      e.scope check_74c873796ae2_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_74c873796ae2_10.required = .no ∧ e.occurred check_74c873796ae2_10.forbidden = .yes) :=
  outcomes check_74c873796ae2_10 e
example : tests check_74c873796ae2_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

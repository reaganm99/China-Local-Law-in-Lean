import Std

/- 《广西壮族自治区铁路安全管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区铁路安全管理条例»

/- 原文
第三十二条　县级以上人民政府和铁路运输企业应当对上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施进行调查，互通情况。对于产权不清、管理主体不明的上跨铁路桥梁、渡槽、管线和下穿铁路涵洞等穿越铁路的设施，由所在地县级以上人民政府组织有关部门与铁路运输企业协商，依照相关规定确定维护、管理单位，签订安全协议，落实安全管理责任。
-/

/- 产权和管理主体未明确的穿越铁路设施。产权不清且管理主体不明时，由所在地县级以上人民政府组织有关部门与铁路运输企业协商，依规确定维护、管理单位，签订安全协议并落实管理责任。 -/
def crossingAssignmentCompliant
    (ownershipUnclear managerUnclear consulted designatedUnderRules agreementSigned
      responsibilitiesImplemented : Bool) : Prop :=
  ownershipUnclear = true ∧ managerUnclear = true →
    consulted = true ∧ designatedUnderRules = true ∧ agreementSigned = true ∧
      responsibilitiesImplemented = true

theorem crossing_assignment_requires_agreement :
    ¬ crossingAssignmentCompliant true true true true false true := by
  intro compliant
  have signature := (compliant ⟨rfl, rfl⟩).2.2.1
  contradiction

example : crossingAssignmentCompliant true true true true true true := by
  intro _
  exact ⟨rfl, rfl, rfl, rfl⟩

example : ¬ crossingAssignmentCompliant true true false true true true := by
  intro compliant
  have consultation := (compliant ⟨rfl, rfl⟩).1
  contradiction

/- 原文
第四十三条　铁路运输企业应当在列车、车站等场所公告有关铁路安全管理的规定，在列车晚点、停运时应当及时向旅客通报信息、说明情况并采取有效应对措施。
旅客及其他进站人员应当接受铁路车站的安全检查。拒不接受安全检查的，铁路车站安全检查人员有权拒绝其进站。
旅客应当持有效乘车凭证并按规定的时间进站乘车，接受查验。拒不接受查验或者超过规定时间的，铁路运输企业有权拒绝其进站乘车。
-/

/- 列车晚点或停运时的旅客通报。列车晚点或停运时，铁路运输企业应及时向旅客通报信息、说明情况并采取有效应对措施。 -/
def passengerDisruptionResponse
    (delayed cancelled noticeTimely explained respondedEffectively : Bool) : Prop :=
  delayed = true ∨ cancelled = true →
    noticeTimely = true ∧ explained = true ∧ respondedEffectively = true

theorem cancellation_requires_passenger_response
    (noticeTimely explained respondedEffectively : Bool)
    (compliant : passengerDisruptionResponse false true noticeTimely explained respondedEffectively) :
    noticeTimely = true ∧ explained = true ∧ respondedEffectively = true :=
  compliant (Or.inr rfl)

example : passengerDisruptionResponse true false true true true := by
  intro _
  exact ⟨rfl, rfl, rfl⟩

example : ¬ passengerDisruptionResponse false true true false true := by
  intro compliant
  have explanation := (compliant (Or.inr rfl)).2.1
  contradiction

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区铁路安全管理条例»

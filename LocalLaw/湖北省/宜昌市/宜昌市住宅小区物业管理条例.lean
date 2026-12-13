import Std

/- 《宜昌市住宅小区物业管理条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市住宅小区物业管理条例»

/- 原文
第二十九条　建设单位应当在新建住宅建设项目竣工验收合格之日起三个月内，将符合国家标准和技术规范的供水、排水、供电、供气、通讯等专业经营设施设备移交给专业经营单位管理和养护，专业经营单位应当接收。
-/

/- 新建住宅专业经营设施设备移交。建设项目竣工验收合格后三个月内，建设单位须向专业经营单位移交符合标准规范的设施设备 -/
def meetsHandoverRequirements (meetsStandards : Bool) (monthsSinceAccepted : Nat) : Prop :=
  meetsStandards = true ∧ monthsSinceAccepted ≤ 3

theorem handover_within_three_months (months : Nat) (h : months ≤ 3) :
    meetsHandoverRequirements true months := by
  exact ⟨rfl, h⟩

example : meetsHandoverRequirements true 3 := by unfold meetsHandoverRequirements; decide
example : ¬ meetsHandoverRequirements true 4 := by unfold meetsHandoverRequirements; decide
example : ¬ meetsHandoverRequirements false 2 := by unfold meetsHandoverRequirements; decide

/- 原文
第三十八条　住宅小区供水、供电、供气、通讯等专业经营单位应当向最终用户收取有关费用，不得强制物业服务人代收，不得因物业服务人拒绝代收而停止提供服务。
物业服务人接受委托代收前款费用的，不得向业主收取手续费等额外费用。
-/

/- 供水、供电、供气、通讯等费用收取。专业经营单位须向最终用户收费，不得强制物业服务人代收或因其拒绝代收停止服务 -/
def operatorMeetsFeeRules (chargesEndUser forcesAgent stopsForRefusal : Bool) : Bool :=
  chargesEndUser && !forcesAgent && !stopsForRefusal

theorem forced_collection_violates_rule (stops : Bool) :
    operatorMeetsFeeRules true true stops = false := by
  simp [operatorMeetsFeeRules]

example : operatorMeetsFeeRules true false false = true := by decide
example : operatorMeetsFeeRules true false true = false := by decide
example : operatorMeetsFeeRules false false false = false := by decide

end LocalLaw.«湖北省».«宜昌市».«宜昌市住宅小区物业管理条例»

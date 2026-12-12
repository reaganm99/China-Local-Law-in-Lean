import Std

/- 《常州市居家养老服务条例》
常州市人民代表大会常务委员会 · 索引公布日 2025-02-05，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
-/

namespace LocalLaw.«江苏省».«常州市».«常州市居家养老服务条例»

/- 原文
第十四条　镇人民政府、街道办事处应当至少配置一个建筑面积不少于一千平方米的综合性养老服务中心，每个村和城市社区应当分别至少配置一个建筑面积不少于二百平方米、三百平方米的居家养老服务站。
-/

/- 各辖区养老服务设施的最低配置。镇和街道至少有一处建筑面积达1000平方米的综合中心，村和城市社区分别至少有一处建筑面积达200平方米、300平方米的服务站。输入为对应类别设施的建筑面积。 -/
inductive Jurisdiction14 where
  | townOrSubdistrict | village | urbanCommunity

def minimumArea14 : Jurisdiction14 → Nat
  | .townOrSubdistrict => 1000
  | .village => 200
  | .urbanCommunity => 300

def minimumProvision14 (jurisdiction : Jurisdiction14) (areas : List Nat) : Bool :=
  areas.any (fun area => decide (minimumArea14 jurisdiction ≤ area))

theorem single_facility_at_threshold_qualifies (jurisdiction : Jurisdiction14) :
    minimumProvision14 jurisdiction [minimumArea14 jurisdiction] = true := by
  cases jurisdiction <;> decide

example : minimumProvision14 .village [200] = true := by decide
example : minimumProvision14 .urbanCommunity [200, 200] = false := by decide
example : minimumProvision14 .townOrSubdistrict [] = false := by decide

/- 原文
第四十五条　本市推进建立养老服务顾问制度。县级市（区）人民政府应当按照常住老年人口的一定比例配备养老服务顾问，为居家老年人提供政策宣传、养老供需对接和服务引导等服务。
-/

/- 养老服务顾问的三项列明服务。面向居家老年人的服务应包括政策宣传、养老供需对接和服务引导。模型核对三项列明服务。 -/
def namedServicesCovered45 (policyOutreach supplyDemandMatching serviceGuidance : Bool) : Bool :=
  policyOutreach && supplyDemandMatching && serviceGuidance

theorem missing_matching_leaves_service_gap (outreach guidance : Bool) :
    namedServicesCovered45 outreach false guidance = false := by
  cases outreach <;> cases guidance <;> decide

example : namedServicesCovered45 true true true = true := by decide
example : namedServicesCovered45 true true false = false := by decide

end LocalLaw.«江苏省».«常州市».«常州市居家养老服务条例»

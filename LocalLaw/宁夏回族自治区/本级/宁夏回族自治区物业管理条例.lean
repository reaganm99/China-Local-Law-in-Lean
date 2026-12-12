import Std

/- 《宁夏回族自治区物业管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区物业管理条例»

/- 原文
第十四条　物业管理区域内，交付业主的专有部分建筑面积达到建筑总面积百分之五十以上的，建设单位应当向物业所在地的街道办事处或者乡（镇）人民政府书面申请成立业主大会。
街道办事处、乡（镇）人民政府应当自接到申请之日起六十日内，负责组织、指导成立首次业主大会会议筹备组。
筹备组成员名单确定后，应当将其成员名单和工作职责在物业管理区域内显著位置公示。
筹备组应当自成立之日起六十日内组织召开首次业主大会会议。
-/

/- 成立业主大会的书面申请。以交付业主的专有部分建筑面积占建筑总面积的比例确定建设单位的书面申请义务，面积以同一单位计且总面积为正。 -/
def ownersMeetingApplicationRequired (delivered total : Nat) : Prop :=
  0 < total ∧ total ≤ 2 * delivered

theorem applicationRequiredAtHalf (delivered : Nat) (positive : 0 < delivered) :
    ownersMeetingApplicationRequired delivered (2 * delivered) := by
  unfold ownersMeetingApplicationRequired
  omega

example : ownersMeetingApplicationRequired 50 100 := by
  unfold ownersMeetingApplicationRequired
  decide

example : ¬ ownersMeetingApplicationRequired 49 100 := by
  unfold ownersMeetingApplicationRequired
  decide

/- 原文
第三十四条　利用业主共有部分进行经营性活动的，应当在征得相关业主、业主大会、物业服务企业的书面同意后，按照规定办理有关手续。共有部分产生的收益应当公开，并纳入专项维修资金专户或者由业主大会决定其用途。
-/

/- 共有部分经营的书面同意。利用业主共有部分经营时，办理有关手续前须取得相关业主、业主大会和物业服务企业的书面同意。 -/
def businessConsentsComplete (owners assembly manager : Bool) : Bool :=
  owners && assembly && manager

theorem assemblyConsentNecessary (owners manager : Bool) :
    businessConsentsComplete owners false manager = false := by
  cases owners <;> cases manager <;> rfl

example : businessConsentsComplete true true true = true := rfl
example : businessConsentsComplete true true false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区物业管理条例»

import Std

/- 《南京市体育经营活动管理条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe
-/

namespace LocalLaw.«江苏省».«南京市».«南京市体育经营活动管理条例»

/- 原文
第十三条　发行单用途预付卡的体育经营者有下列情形的，体育等行政部门应当综合投诉举报、检查执法以及有关政务数据等情况，及时实施风险警示：
（一）体育经营者及其法定代表人、主要负责人、实际控制人被列为被执行人的；
（二）被列入经营异常名录、纳入另册管理的；
（三）停业、歇业、正在办理注销登记或者迁移服务场所的；
（四）未按照规定备案的；
（五）法律、法规规定的其他情形。
-/

/- 单用途预付卡经营风险警示。发卡体育经营者出现条文所列任一风险情形时，行政部门应综合有关情况及时实施风险警示。 -/
def sportsWarning (issued enforcement listing closure filingFailure other : Bool) : Bool :=
  issued && (enforcement || listing || closure || filingFailure || other)

theorem filingFailureTriggersSportsWarning (enforcement listing closure other : Bool) :
    sportsWarning true enforcement listing closure true other = true := by
  cases enforcement <;> cases listing <;> cases closure <;> rfl

example : sportsWarning true false false false true false = true := rfl
example : sportsWarning false false false false true false = false := rfl

/- 原文
第十五条　消费者参加有关活动、接受有关服务应当依法履行合同义务，尊重公序良俗，遵守下列规定：
（一）遵守体育经营场所的规定；
（二）服从现场工作人员的指导和管理；
（三）规范使用体育经营场所的设施和器材；
（四）如实陈述与活动或者服务要求有关的年龄、身体状况、技能等事实。
-/

/- 体育活动和服务的消费者遵守要求。对遵守场所规定、服从现场指导管理、规范使用设施器材、如实陈述相关事实四项作合取判断。 -/
def sportsRequirements (venue staff equipment truthful : Bool) : Bool :=
  venue && staff && equipment && truthful

theorem missingTruthfulDisclosureFailsSportsRequirements (venue staff equipment : Bool) :
    sportsRequirements venue staff equipment false = false := by
  simp [sportsRequirements]

example : sportsRequirements true true true true = true := rfl
example : sportsRequirements true true true false = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市体育经营活动管理条例»

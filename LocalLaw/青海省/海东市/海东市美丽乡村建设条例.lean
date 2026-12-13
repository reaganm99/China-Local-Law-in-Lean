import Std

/- 《海东市美丽乡村建设条例》
海东市人民代表大会常务委员会 · 索引公布日 2020-12-15，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
-/

namespace LocalLaw.«青海省».«海东市».«海东市美丽乡村建设条例»

/- 原文
第二十一条　村民委员会配合乡（镇）人民政府及时整治、清理存在安全隐患的破损、废弃建筑物，美化村庄的外墙、屋顶、窗户、栏杆等，规范太阳能热水器、管线设备等相关设施的安装。
-/

/- 村民委员会协助清理。村民委员会配合乡镇人民政府及时整治、清理存在安全隐患的破损或废弃建筑。 -/
def villageCleanupDuty (villageCommittee damaged abandoned safetyHazard : Bool) : Bool :=
  villageCommittee && (damaged || abandoned) && safetyHazard

theorem cleanup_requires_safety_hazard (committee damaged abandoned : Bool) : villageCleanupDuty committee damaged abandoned false = false := by
  cases committee <;> cases damaged <;> cases abandoned <;> rfl

example : villageCleanupDuty true false true true = true := by decide
example : villageCleanupDuty true true false false = false := by decide

/- 原文
第五十六条　违反本条例规定，应受罚款处罚的违法行为人自愿参加美丽乡村建设相关社会服务的，相关主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，相关主管部门可以对其从轻、减轻或者免予处罚。
-/

/- 社会服务及处罚裁量。依法应受罚款且自愿参加相应社会服务时，主管部门可安排服务；实际参加并完成后才进入本条的处罚裁量。 -/
def serviceMitigationEligible (competentDepartment fineApplicable volunteered participated completed : Bool) : Bool :=
  competentDepartment && fineApplicable && volunteered && participated && completed

theorem mitigation_requires_completion (agency fine willing participated : Bool) : serviceMitigationEligible agency fine willing participated false = false := by
  cases agency <;> cases fine <;> cases willing <;> cases participated <;> rfl

example : serviceMitigationEligible true true true true true = true := by decide
example : serviceMitigationEligible true true true true false = false := by decide

end LocalLaw.«青海省».«海东市».«海东市美丽乡村建设条例»

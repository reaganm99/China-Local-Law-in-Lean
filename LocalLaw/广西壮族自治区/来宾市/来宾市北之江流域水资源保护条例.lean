import Std

/- 《来宾市北之江流域水资源保护条例》
来宾市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市北之江流域水资源保护条例»

/- 原文
第八条　市、北之江流域县（区）、乡（镇）实行河长制，分级分段组织领导本行政区域内北之江流域水资源保护工作，健全工作机制，确立目标管理，强化考核问责。
北之江流域村民委员会、居民委员会协助做好本区域内河流的管护、巡查等相关工作，及时上报发现的违法活动。
-/

/- 基层委员会上报义务。流域内村民委员会和居民委员会应及时上报发现的违法活动 -/
inductive RiverCommittee where
  | village | residents | other
def mustPromptlyReportRiverViolation (committee : RiverCommittee) (inBasin violationDiscovered : Bool) : Bool :=
  match committee with
  | .village | .residents => inBasin && violationDiscovered
  | .other => false
theorem residentCommitteeMustReportDiscoveredViolation :
    mustPromptlyReportRiverViolation .residents true true = true := by decide
example : mustPromptlyReportRiverViolation .village true true = true := by decide
example : mustPromptlyReportRiverViolation .village true false = false := by decide

/- 原文
第三十二条　市、北之江流域县（区）人民政府渔业行政主管部门应当依照北之江流域水资源保护规划、北之江水功能区划等有关要求，科学指导北之江流域的水产养殖，积极推广洁水养殖技术，推行生态养殖模式。
在北之江流域内从事水产养殖生产的单位或者个人应当合理投饵、施肥、使用药物，防止造成水污染和生态破坏。禁止在北之江流域的河流、湖泊、水库等自然水体中进行造成水域环境污染的投饲养殖或者其他可能造成水体严重污染的水产养殖。
-/

/- 水产养殖指导职责。市与流域县区人民政府渔业行政主管部门应依据保护规划、水功能区划等要求指导水产养殖 -/
def meetsAquacultureGuidanceRequirements (fisheriesAuthority protectionPlan waterFunctionZoning otherApplicableRequirements : Bool) : Bool :=
  fisheriesAuthority && protectionPlan && waterFunctionZoning && otherApplicableRequirements
theorem guidanceMustRespectWaterFunctionZoning :
    meetsAquacultureGuidanceRequirements true true false true = false := by decide
example : meetsAquacultureGuidanceRequirements true true true true = true := by decide
example : meetsAquacultureGuidanceRequirements true false true true = false := by decide

/- 原文
第四十四条　违反本条例第二十二条第二款规定侵占林地、擅自改变林地用途或者毁林开垦的，进行非更新性、非抚育性砍伐和其他破坏水源涵养林、护岸林以及其他植被行为的，由县级以上人民政府林业主管部门依照有关法律、法规处罚。
-/

/- 林业主管部门依有关法律法规处罚的权限。对符合所列林地或植被违法情形的行为，由县级以上林业主管部门依有关法律法规处罚 -/
def hasForestrySanctionAuthority (forestryDepartment countyOrAbove coveredViolation applicableLegalBasis : Bool) : Bool :=
  forestryDepartment && countyOrAbove && coveredViolation && applicableLegalBasis
theorem forestrySanctionRequiresCountyLevelOrAbove :
    hasForestrySanctionAuthority true false true true = false := by decide
example : hasForestrySanctionAuthority true true true true = true := by decide
example : hasForestrySanctionAuthority true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市北之江流域水资源保护条例»

import Std

/- 《内蒙古自治区节约用水条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区节约用水条例»

/- 原文
第十二条　自治区用水定额由自治区人民政府有关行业主管部门提出，经同级水行政、标准化主管部门审核同意后，由自治区人民政府公布，并报国务院水行政、标准化主管部门备案。
自治区用水定额应当根据经济社会发展水平、水资源状况、产业结构变化和技术进步等情况适时修订。
-/

/- 自治区用水定额公布前审核。建模由自治区有关行业主管部门提出并经同级水行政和标准化主管部门审核同意的公布前条件 -/
def quotaReadyForPublication (sectorProposal waterAssent standardsAssent : Bool) : Bool :=
  sectorProposal && waterAssent && standardsAssent

theorem publicationRequiresStandardsAssent (sectorProposal waterAssent : Bool) :
    quotaReadyForPublication sectorProposal waterAssent false = false := by
  simp [quotaReadyForPublication]

example : quotaReadyForPublication true true true = true := by decide
example : quotaReadyForPublication true false true = false := by decide

/- 原文
第十七条　水资源严重短缺地区、地下水超采地区应当严格控制高耗水产业项目建设，禁止新建并限期淘汰不符合国家和自治区产业政策的高耗水产业项目。
-/

/- 特定地区高耗水产业项目限制。建模水资源严重短缺或地下水超采地区对不符合国家和自治区产业政策的高耗水产业项目适用的新建禁止条件 -/
def newProjectProhibited (seriousScarcity groundwaterOverdraft highWaterUse policyNoncompliance : Bool) :
    Bool :=
  (seriousScarcity || groundwaterOverdraft) && highWaterUse && policyNoncompliance

theorem eitherRegionSufficesForNewProjectBan (scarcity overdraft : Bool)
    (h : scarcity || overdraft = true) :
    newProjectProhibited scarcity overdraft true true = true := by
  cases scarcity <;> cases overdraft <;> simp_all [newProjectProhibited]

example : newProjectProhibited false true true true = true := by decide
example : newProjectProhibited true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区节约用水条例»

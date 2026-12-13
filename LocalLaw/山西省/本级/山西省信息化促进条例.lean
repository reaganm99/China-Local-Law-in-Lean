import Std

/- 《山西省信息化促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2013-08-01，施行日 2013-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
-/

namespace LocalLaw.«山西省».«本级».«山西省信息化促进条例»

/- 原文
第十三条　省质量技术监督部门会同省信息化主管部门根据国家信息化建设标准和技术规范，制定本省信息化建设标准和技术规范并监督实施。
-/

/- 地方信息化标准。制定工作由省质量技术监督部门会同省信息化主管部门进行，并以国家标准及技术规范为依据 -/
def conformsToStandardMakingRule (qualityDepartment informationDepartment
    usesNationalStandards usesNationalSpecifications : Bool) : Bool :=
  qualityDepartment && informationDepartment &&
    usesNationalStandards && usesNationalSpecifications

theorem missingNationalSpecifications (qualityDepartment informationDepartment
    usesNationalStandards : Bool) :
    conformsToStandardMakingRule qualityDepartment informationDepartment
      usesNationalStandards false = false := by
  simp [conformsToStandardMakingRule]

example : conformsToStandardMakingRule true true true true = true := by decide
example : conformsToStandardMakingRule true false true true = false := by decide

/- 原文
第四十九条　违反本条例规定，未取得相应资质，从事信息基础设施建设、计算机信息系统集成、信息系统工程监理等信息化服务和工程建设、监理活动的，由信息化主管部门责令限期改正，没收违法所得，并处合同标的价款百分之三的罚款。
违反本条例规定，建设单位将信息工程发包给不具备相应资质单位的，由信息化主管部门责令改正；有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 无资质从事所列活动的罚款。第一款的罚款以合同标的价款的百分之三计算，以最小货币单位的一百分之一表示以避免预设舍入方式 -/
def unqualifiedFineHundredths (conductedCoveredActivity hasQualification : Bool)
    (contractPrice : Nat) : Nat :=
  if conductedCoveredActivity && !hasQualification then 3 * contractPrice else 0

theorem unqualifiedFineIncreases (contractPrice : Nat) :
    unqualifiedFineHundredths true false (contractPrice + 1) =
      unqualifiedFineHundredths true false contractPrice + 3 := by
  simp [unqualifiedFineHundredths, Nat.mul_add]

example : unqualifiedFineHundredths true false 101 = 303 := by decide
example : unqualifiedFineHundredths true true 101 = 0 := by decide

end LocalLaw.«山西省».«本级».«山西省信息化促进条例»

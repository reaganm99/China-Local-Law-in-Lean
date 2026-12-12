import Std

/- 《黑龙江省城市民族工作条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2018-06-28，施行日 2018-06-28
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省城市民族工作条例»

/- 原文
第九条　凡是以经营生产少数民族特需用品为主的企业，以少数民族为主要服务对象的企业，由少数民族兴办并以少数民族职工为主的企业均属民族企业。\
城市民族企业由市有关主管部门申报工商行政管理部门和民族工作部门共同认定。非民族企业不得以少数民族的族称或标志组成企业名称和悬挂牌匾。\
对民族企业和民族贸易网点进行异地搬迁改造，应事先征得当地民族工作部门的同意。\
-/

/- 民族企业实体类别。建模实体分类条件，另款有关部门共同认定的程序独立适用 -/
def meetsEthnicEnterpriseCategory (mainlySpecialGoods mainlyServesMinorities
    foundedByMinorities mainlyMinorityEmployees : Bool) : Bool :=
  mainlySpecialGoods || mainlyServesMinorities ||
    (foundedByMinorities && mainlyMinorityEmployees)

theorem qualifiesByFoundersAndWorkforce (goods services : Bool) :
    meetsEthnicEnterpriseCategory goods services true true = true := by
  cases goods <;> cases services <;> decide

example : meetsEthnicEnterpriseCategory false false true true = true := by decide
example : meetsEthnicEnterpriseCategory false false true false = false := by decide

/- 原文
第十条　民族企业的承包或租赁，在同等条件下，相应的少数民族职工优先。\
承包、租赁民族企业的经营者不得随意改变企业的经营方向。\
-/

/- 民族企业承包或租赁。在同等条件下给予相应少数民族职工优先 -/
def ethnicEnterpriseContractPriority (isEthnicEnterprise isContracting isLeasing
    equalConditions eligibleEmployee : Bool) : Bool :=
  isEthnicEnterprise && (isContracting || isLeasing) && equalConditions && eligibleEmployee

theorem priorityUnderEqualConditions (contract lease : Bool)
    (h : (contract || lease) = true) :
    ethnicEnterpriseContractPriority true contract lease true true = true := by
  simp [ethnicEnterpriseContractPriority, h]

example : ethnicEnterpriseContractPriority true false true true true = true := by decide
example : ethnicEnterpriseContractPriority true true false false true = false := by decide

/- 原文
第二十五条　各级人民政府及有关部门对各少数民族联合举办的大型文体活动和各民族的传统文体活动应给予支持。\
-/

/- 文体活动支持。联合举办的大型文体活动和各民族传统文体活动各为一类 -/
def culturalActivitySupportRequired (isCulturalOrSportsActivity
    jointlyHeldByMinorities isLarge isEthnicTraditional : Bool) : Bool :=
  isCulturalOrSportsActivity && ((jointlyHeldByMinorities && isLarge) || isEthnicTraditional)

theorem traditionalActivityGetsSupport (joint large : Bool) :
    culturalActivitySupportRequired true joint large true = true := by
  cases joint <;> cases large <;> decide

example : culturalActivitySupportRequired true true true false = true := by decide
example : culturalActivitySupportRequired true true false false = false := by decide

/- 原文
第三十二条　县人民政府所在地的镇、较大的镇的民族工作，参照本条例执行。\
-/

/- 镇的民族工作。县人民政府所在地的镇或较大的镇参照执行，镇的规模分类由事实给出 -/
def townEthnicWorkByReference (isTown isEthnicWork
    isCountyGovernmentSeat isLargeTown : Bool) : Bool :=
  isTown && isEthnicWork && (isCountyGovernmentSeat || isLargeTown)

theorem countySeatTownReferenced (large : Bool) :
    townEthnicWorkByReference true true true large = true := by
  cases large <;> decide

example : townEthnicWorkByReference true true false true = true := by decide
example : townEthnicWorkByReference true true false false = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省城市民族工作条例»

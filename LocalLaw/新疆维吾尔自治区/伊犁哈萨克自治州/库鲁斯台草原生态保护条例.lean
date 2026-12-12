import Std

/- 《库鲁斯台草原生态保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-12-24，施行日 2022-12-24
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«库鲁斯台草原生态保护条例»

/- 原文
第六条　塔城地区林业和草原主管部门会同有关部门编制库鲁斯台草原保护、建设、利用规划，报地区行署批准实施。
库鲁斯台草原保护、建设、利用规划应当包括草原保护、建设、利用的长期目标、近期目标和措施，草原功能分区和各项建设的总体部署，各项专业规划等。
-/

/- 第一款。地区林业和草原主管部门会同有关部门编制规划，报地区行署批准实施。 -/
def planningProcedure (forestryDepartmentPrepared relevantDepartmentsParticipated
    administrationApproved : Bool) : Bool :=
  forestryDepartmentPrepared && relevantDepartmentsParticipated && administrationApproved

theorem planningRequiresApproval (f d a : Bool)
    (compliant : planningProcedure f d a = true) : a = true := by
  cases a <;> simp_all [planningProcedure]

example : planningProcedure true true true = true := by decide
example : planningProcedure true true false = false := by decide
example : planningProcedure true false true = false := by decide

/- 原文
第七条　塔城地区行署、库鲁斯台草原所在地的县（市）人民政府应当建立库鲁斯台草原保护的资金投入与保障机制，并列入本级财政预算。
-/

/- 全条。塔城地区行署和草原所在地县（市）政府应当建立保护资金投入与保障机制并列入本级财政预算。 -/
def protectionFundingCompliant (regionalAdministration localCountyOrCityGovernment
    establishedMechanism includedInOwnBudget : Bool) : Bool :=
  !(regionalAdministration || localCountyOrCityGovernment) ||
    (establishedMechanism && includedInOwnBudget)

theorem mechanismAloneInsufficient (r c : Bool) (covered : (r || c) = true) :
    protectionFundingCompliant r c true false = false := by
  simp [protectionFundingCompliant, covered]

example : protectionFundingCompliant false true true true = true := by decide
example : protectionFundingCompliant true false true false = false := by decide
example : protectionFundingCompliant true false false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«库鲁斯台草原生态保护条例»

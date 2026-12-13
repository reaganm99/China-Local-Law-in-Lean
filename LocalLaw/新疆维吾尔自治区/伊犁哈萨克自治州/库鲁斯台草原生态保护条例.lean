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


/- 《库鲁斯台草原生态保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-12-24，施行日 2022-12-24
https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«库鲁斯台草原生态保护条例».Extra3

/- 原文
第三条　库鲁斯台草原实行生态保护优先，生态保护与综合治理相结合，人口、社会与自然生态相协调，经济发展与资源环境相适应的方针。
-/

/- 全文。生态保护优先，与综合治理结合，协调人口社会自然及经济资源环境。 -/
def grasslandPolicy3 (ecologyFirst comprehensiveGovernance populationSocietyEcology economicResourceAlignment : Bool) : Bool := ecologyFirst && comprehensiveGovernance && populationSocietyEcology && economicResourceAlignment
theorem grasslandPolicy3Positive : grasslandPolicy3 true true true true = true := rfl
example : grasslandPolicy3 true true true true = true := rfl
example : grasslandPolicy3 false true true true = false := rfl

/- 原文
第十四条　禁止在库鲁斯台草原建立砖瓦窑，从事采砂、采石、采挖野生植物、破坏植被或者凿井、爆破、建坟、筑塘等活动。
-/

/- 法定活动范围。在草原内禁止设置砖瓦窑、采砂采石、毁坏植物及其他列明活动。 -/
def grasslandActivityBan14 (onProtectedGrassland createsKiln mining harmsPlants otherSpecifiedWorks : Bool) : Bool := onProtectedGrassland && (createsKiln || mining || harmsPlants || otherSpecifiedWorks)
theorem grasslandActivityBan14Positive : grasslandActivityBan14 true false true false false = true := rfl
example : grasslandActivityBan14 true false true false false = true := rfl
example : grasslandActivityBan14 false true true true true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«库鲁斯台草原生态保护条例».Extra3

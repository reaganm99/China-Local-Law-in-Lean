import Std

/- 《山西省畜禽屠宰管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f
-/

namespace LocalLaw.«山西省».«本级».«山西省畜禽屠宰管理条例»

/- 原文
第二十七条　畜禽定点屠宰厂（场）应当按照国家统计调查制度的要求，向县（市、区）人民政府农业农村主管部门报送畜禽屠宰、畜禽产品销售等相关信息。
畜禽定点屠宰厂（场）每年一月底前将上一年度的生产经营情况和管理制度执行情况向县（市、区）人民政府农业农村主管部门报告。
-/

/- 上一年度情况的报告。定点厂场应在每年一月底前向属地县级农业农村主管部门报告上一年度生产经营及管理制度执行情况 -/
def article27MeetsAnnualReportingRequirement (byEndOfJanuary
    toLocalAgricultureAuthority coversPriorOperations coversPriorManagement : Bool) : Bool :=
  byEndOfJanuary && toLocalAgricultureAuthority && coversPriorOperations &&
    coversPriorManagement

theorem annualReportRequiresManagementInformation (onTime recipient operations : Bool) :
    article27MeetsAnnualReportingRequirement onTime recipient operations false = false := by
  cases onTime <;> cases recipient <;> cases operations <;> rfl

example : article27MeetsAnnualReportingRequirement true true true true = true := rfl
example : article27MeetsAnnualReportingRequirement true false true true = false := rfl

/- 原文
第四十二条　猪、牛、羊、鸡以外其他人工饲养的畜禽屠宰活动及其监督管理，参照本条例执行。
-/

/- 其他人工饲养畜禽的参照执行。猪、牛、羊、鸡以外其他人工饲养畜禽的屠宰与监督管理，参照条例执行 -/
inductive Article42Species where
  | pig
  | cattle
  | sheep
  | chicken
  | otherLivestockOrPoultry

def article42AppliesByReference (species : Article42Species)
    (artificiallyReared : Bool) : Bool :=
  match species with
  | .otherLivestockOrPoultry => artificiallyReared
  | _ => false

theorem listedSpeciesDoNotUseReferenceRoute (artificiallyReared : Bool) :
    article42AppliesByReference .pig artificiallyReared = false ∧
    article42AppliesByReference .cattle artificiallyReared = false ∧
    article42AppliesByReference .sheep artificiallyReared = false ∧
    article42AppliesByReference .chicken artificiallyReared = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

example : article42AppliesByReference .otherLivestockOrPoultry true = true := rfl
example : article42AppliesByReference .otherLivestockOrPoultry false = false := rfl

end LocalLaw.«山西省».«本级».«山西省畜禽屠宰管理条例»

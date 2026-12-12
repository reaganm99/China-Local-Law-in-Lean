import Std

/- 《无锡市残疾人保护条例》
无锡市人民代表大会常务委员会 · 索引公布日 2016-09-30，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市残疾人保护条例»

/- 原文
第三十六条　各级人民政府和有关部门应当将残疾人福利性单位和辅助性就业机构的产品或者服务纳入政府采购目录；在同等条件下，政府采购应当优先购买。
-/

/- 同等条件下的政府采购。对残疾人福利性单位或辅助性就业机构的产品或服务，在同等条件下优先购买。 -/
def procurementPriority (welfareUnit supportedEmployment equalTerms : Bool) : Bool :=
  (welfareUnit || supportedEmployment) && equalTerms

theorem procurementPriority_iff (welfareUnit supportedEmployment equalTerms : Bool) :
    procurementPriority welfareUnit supportedEmployment equalTerms = true ↔
      (welfareUnit = true ∨ supportedEmployment = true) ∧ equalTerms = true := by
  cases welfareUnit <;> cases supportedEmployment <;> cases equalTerms <;> decide

example : procurementPriority false true true = true := by decide
example : procurementPriority true false false = false := by decide

/- 原文
第四十四条　市、县级市、区人民政府应当帮助和扶持残疾人参加社会保险。
参加居民养老保险的重度残疾人，其个人缴费按照最低档次缴费标准由政府给予全额补贴；参加居民基本医疗保险的重度残疾人，其个人缴费按照其对应的缴费标准由政府给予全额补贴。
-/

/- 重度残疾人参加居民保险的个人缴费补贴。重度残疾人参保时，居民养老保险按最低档、居民基本医疗保险按对应标准全额补贴。 -/
inductive ResidentInsurance where
  | pension
  | basicMedical

def fullSubsidy (severe enrolled : Bool) (insurance : ResidentInsurance)
    (minimum corresponding : Nat) : Nat :=
  if severe && enrolled then
    match insurance with
    | .pension => minimum
    | .basicMedical => corresponding
  else 0

theorem fullSubsidyRates (minimum corresponding : Nat) :
    fullSubsidy true true .pension minimum corresponding = minimum ∧
    fullSubsidy true true .basicMedical minimum corresponding = corresponding := by
  exact ⟨rfl, rfl⟩

example : fullSubsidy true true .basicMedical 100 250 = 250 := by decide
example : fullSubsidy true false .pension 100 250 = 0 := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市残疾人保护条例»

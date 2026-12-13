import Std

/- 《天津市养犬管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2005-12-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
-/

namespace LocalLaw.«天津市».«本级».«天津市养犬管理条例»

/- 原文
第十条　在本市行政区域内养犬，应当经公安机关登记，领取养犬登记证。
单位和个人养犬到其所在地的公安派出所办理养犬登记；其中部队、公安、科研、医疗卫生、动物表演、重要仓储单位养犬，以及境外来津人员养犬的，到市公安机关办理养犬登记。
-/

/- 第二款。所列六类单位和境外来津人员到市公安机关登记，其他养犬单位和个人到所在地公安派出所登记 -/
inductive KeeperRegistrationClass where
  | military | publicSecurity | research | healthInstitution
  | animalPerformance | importantStorage | overseasArrival | ordinary

inductive DogRegistrationOffice where
  | localPoliceStation | municipalPublicSecurity
  deriving DecidableEq

def usesMunicipalRegistration : KeeperRegistrationClass → Bool
  | .ordinary => false
  | _ => true

def dogRegistrationOffice (keepsInTianjin : Bool) (keeper : KeeperRegistrationClass) :
    Option DogRegistrationOffice :=
  if keepsInTianjin then
    some (if usesMunicipalRegistration keeper then .municipalPublicSecurity else .localPoliceStation)
  else none

theorem registrationOfficeForLocalKeeping (keeper : KeeperRegistrationClass)
    (keepsInTianjin : Bool) (h : keepsInTianjin = true) :
    dogRegistrationOffice keepsInTianjin keeper = some .municipalPublicSecurity ↔
      keeper ≠ .ordinary := by
  cases keeper <;> simp [dogRegistrationOffice, h, usesMunicipalRegistration, reduceCtorEq]

example : dogRegistrationOffice true .overseasArrival = some .municipalPublicSecurity := by decide
example : dogRegistrationOffice true .ordinary ≠ some .municipalPublicSecurity := by decide
example : dogRegistrationOffice false .research = none := by decide

/- 原文
第十五条　部队、公安、科研、医疗卫生单位因工作特殊需要养犬的，免收养犬管理服务费。
盲人养导盲犬和肢体重残人养扶助犬的，凭《中华人民共和国残疾人证》免收养犬管理服务费。独居的生活困难的鳏寡老人养犬的，减半收取第一年度的管理服务费。
-/

/- 第二款末句。独居、生活困难的鳏寡老人养犬，首年度适用管理服务费减半规则 -/
def eligibleForFirstYearHalfFee (livesAlone hardship widowedElder : Bool) (year : Nat) : Bool :=
  livesAlone && hardship && widowedElder && (year == 1)

theorem halfFeeOnlyForEligibleFirstYear (livesAlone hardship widowedElder : Bool)
    (year : Nat) (h : eligibleForFirstYearHalfFee livesAlone hardship widowedElder year = true) :
    livesAlone = true ∧ hardship = true ∧ widowedElder = true ∧ year = 1 := by
  simpa [eligibleForFirstYearHalfFee, Bool.and_eq_true, and_assoc] using h

example : eligibleForFirstYearHalfFee true true true 1 = true := by decide
example : eligibleForFirstYearHalfFee true true true 2 = false := by decide
example : eligibleForFirstYearHalfFee false true true 1 = false := by decide

/- 原文
第十九条　养犬人必须遵守下列规定：
（一）携犬出户时携带养犬登记证，由成年人用束犬链牵领，并应当避让他人，特别是避让老年人、残疾人、孕妇和儿童；因检疫、诊疗等特殊情况携犬出户时，将犬装在犬笼内，不得牵领。
（二）携犬乘坐电梯的，应当避开乘坐电梯的高峰时间，并为犬戴嘴套或者将犬装入犬笼、犬袋。居民委员会、村民委员会、业主委员会可以根据实际情况确定禁止携犬进入电梯的时间。
（三）不得携犬乘坐除客运出租车以外的公共交通工具，携犬乘坐客运出租车时须征得驾驶人同意。
（四）不得携犬进入市场、商店、商业街区、饭店、公园、公共绿地、学校、医院、展览馆、影剧院、体育场馆、社区公共健身场所、游乐场、候车室和其他人员聚集的公共场所。
（五）在重点管理区携犬出户时，携犬人及时清除犬排泄的粪便。
（六）对烈性犬、大型犬实行拴养或者圈养。
（七）不得虐待、遗弃所养犬。
（八）不得妨碍、侵害他人的合法权益，不得干扰、影响相邻居民的正常生活。
-/

/- 第二项。携犬乘坐电梯应避开高峰和有关委员会确定的禁入时段，并使用嘴套、犬笼或犬袋 -/
def compliesWithDogElevatorRule (peakTime restrictedTime muzzle cage bag : Bool) : Bool :=
  !peakTime && !restrictedTime && (muzzle || cage || bag)

theorem elevatorTimeRestrictionAppliesWithEquipment (peakTime restrictedTime muzzle cage bag : Bool)
    (h : peakTime = true ∨ restrictedTime = true) :
    compliesWithDogElevatorRule peakTime restrictedTime muzzle cage bag = false := by
  rcases h with hp | hr
  · simp [compliesWithDogElevatorRule, hp]
  · simp [compliesWithDogElevatorRule, hr]

example : compliesWithDogElevatorRule false false false false true = true := by decide
example : compliesWithDogElevatorRule false true true false false = false := by decide
example : compliesWithDogElevatorRule false false false false false = false := by decide

end LocalLaw.«天津市».«本级».«天津市养犬管理条例»


/- 《天津市养犬管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2005-12-08
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
-/

namespace LocalLaw.«天津市».«本级».«天津市养犬管理条例».Extra16

/- 原文
第十六条　养犬缴纳的费用集中上缴国库，纳入财政预算管理。养犬管理工作以及服务需要支出的费用，由政府财政预算列支。
-/

/- 养犬费用上缴及支出预算。缴费集中上缴国库并纳财政预算，管理支出由财政预算列支 -/
def dogFeesFiscalBudget (dogManagementFee paidToTreasury includedInFiscalBudget dogServiceExpense fundedFromFiscalBudget : Bool) : Bool :=
  (dogManagementFee && paidToTreasury && includedInFiscalBudget) || (dogServiceExpense && fundedFromFiscalBudget)

theorem dogFeesFiscalBudgetBoundary :
    dogFeesFiscalBudget true true true true true = true ∧ dogFeesFiscalBudget true true false true false = false := by decide

example : dogFeesFiscalBudget true true true true true = true := by decide
example : dogFeesFiscalBudget true true false true false = false := by decide

/- 原文
第二十二条　所养犬伤害他人的，养犬人应当立即将被伤害人送至医疗卫生机构诊治并先行垫付医疗费，将伤人犬及时送交公安机关设立的犬类留检所，由畜牧部门进行检疫，医疗和检疫所需费用由相关责任人承担。
-/

/- 犬伤先行垫付及责任费用。养犬人应送受害人诊治并先垫付，医疗检疫费用由责任人负担 -/
def dogInjuryInitialMedicalCost (dogInjuredAnother keeperInitialMedicalAdvance responsibleParty listedMedicalOrQuarantineExpense : Bool) : Bool :=
  dogInjuredAnother && (keeperInitialMedicalAdvance || (responsibleParty && listedMedicalOrQuarantineExpense))

theorem dogInjuryInitialMedicalCostBoundary :
    dogInjuryInitialMedicalCost true true true true = true ∧ dogInjuryInitialMedicalCost false true true true = false := by decide

example : dogInjuryInitialMedicalCost true true true true = true := by decide
example : dogInjuryInitialMedicalCost false true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市养犬管理条例».Extra16

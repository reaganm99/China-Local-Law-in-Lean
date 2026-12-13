import Std

/- 《九江市城市养犬管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2024-12-12，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a06e1af93bae
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市养犬管理条例»

/- 原文
第一条　为了加强城市养犬管理，规范城市养犬行为，提升城市文明程度，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》《江西省动物防疫条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条文列明规范城市养犬行为并提升城市文明程度。 -/
def listsUrbanDogPurposes (regulatesKeeping : Bool) (improvesCivility : Bool) := regulatesKeeping && improvesCivility

theorem listsUrbanDogPurposesCondition (regulatesKeeping : Bool) (improvesCivility : Bool) (h₁ : regulatesKeeping = true) (h₂ : improvesCivility = true) :
    listsUrbanDogPurposes regulatesKeeping improvesCivility = true := by
  simp [listsUrbanDogPurposes, *]

example : listsUrbanDogPurposes true true = true := by decide
example : listsUrbanDogPurposes true false = false := by decide

/- 原文
第二条　本市城市管理区内的养犬行为及相关管理活动，适用本条例。
本条例所称城市管理区，包括市辖区、县（市）中心城区、实行城市化管理的乡（镇）等区域，具体范围由市、县（市）人民政府决定并向社会公布。
军用、警用、搜救等工作犬，导盲、扶助等服务犬，以及动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只的管理，不适用本条例。
-/

/- 适用范围。城市管理区内的普通养犬适用条例，列明的特定用途犬只管理除外。 -/
def dogManagementApplies (inUrbanArea : Bool) (exemptDog : Bool) := inUrbanArea && !exemptDog

theorem dogManagementAppliesCondition (inUrbanArea : Bool) (exemptDog : Bool) (h₁ : inUrbanArea = true) (h₂ : exemptDog = false) :
    dogManagementApplies inUrbanArea exemptDog = true := by
  simp [dogManagementApplies, *]

example : dogManagementApplies true false = true := by decide
example : dogManagementApplies true true = false := by decide

/- 原文
第三条　市、县（市、区）人民政府应当建立养犬管理工作协调机制，保障养犬管理工作经费。
公安机关是城市养犬管理的主管部门，负责养犬登记管理以及流浪犬捕捉、犬只收容救助和依法查处相关违法养犬行为等工作。
农业农村主管部门负责犬只检疫和疫情监测，实施犬只防疫监督管理，指导犬只免疫、诊疗和病死犬只无害化处理等工作。
城市管理部门负责监督管理养犬影响城市环境卫生的行为。
卫生健康主管部门负责犬伤病人救治、人用狂犬病疫苗注射、人类狂犬病疫情监测及卫生宣传教育等工作。
市场监督管理、财政、住房和城乡建设、民政等部门按照各自职责做好养犬管理相关工作。
乡（镇）人民政府、街道办事处应当组织群众做好本辖区内的犬只疫病预防与控制工作。居（村）民委员会协助做好养犬管理相关工作。
-/

/- 政府协调保障。市和县级政府须建立协调机制并保障工作经费。 -/
def governmentSupportComplete (coordinationEstablished : Bool) (budgetSecured : Bool) := coordinationEstablished && budgetSecured

theorem governmentSupportCompleteCondition (coordinationEstablished : Bool) (budgetSecured : Bool) (h₁ : coordinationEstablished = true) (h₂ : budgetSecured = true) :
    governmentSupportComplete coordinationEstablished budgetSecured = true := by
  simp [governmentSupportComplete, *]

example : governmentSupportComplete true true = true := by decide
example : governmentSupportComplete true false = false := by decide

/- 原文
第六条　城市养犬实行限养管理。个人饲养犬只的，每户不得超过两只。
禁止饲养、携带危险犬只，法律、法规另有规定的除外。危险犬只标准、名录由市人民政府公安机关会同同级农业农村主管部门确定或者调整，并向社会公布。
-/

/- 个人限养数量。个人每户饲养不得超过两只。 -/
def householdWithinLimit (dogs : Nat) := decide (dogs ≤ 2)

theorem householdWithinLimitCondition (dogs : Nat) (h : dogs ≤ 2) :
    householdWithinLimit dogs = true := by
  simp [householdWithinLimit, *]

example : householdWithinLimit 2 = true := by decide
example : householdWithinLimit 3 = false := by decide

/- 原文
第十六条　违反本条例第六条第一款规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期不改正的，每超养一只处二千元罚款，并没收超过限养数量的犬只。
违反本条例第六条第二款规定，饲养危险犬只的，由公安机关责令改正；拒不改正的，没收犬只，并对单位处每只一万元罚款，对个人处每只五千元罚款。
-/

/- 个人超养逾期罚款。逾期不改正时，按超过两只的数量每只二千元计算罚款。 -/
def excessDogFine (dogs : Nat) (pastDeadlineUncorrected : Bool) := if pastDeadlineUncorrected then (dogs - 2) * 2000 else 0

theorem excessDogFineCondition (dogs : Nat) (pastDeadlineUncorrected : Bool) (h : pastDeadlineUncorrected = true) :
    excessDogFine dogs pastDeadlineUncorrected = (dogs - 2) * 2000 := by
  simp [excessDogFine, *]

example : excessDogFine 4 true = 4000 := by decide
example : excessDogFine 4 false = 0 := by decide

/- 原文
第十七条　违反本条例第十三条第二款规定，遗弃犬只的，由公安机关责令限期改正；逾期未改正的，处三千元罚款；情节严重的，处五千元罚款。
-/

/- 遗弃罚款。逾期未改正的罚款通常为三千元，情节严重为五千元。 -/
def abandonmentFine (pastDeadlineUncorrected : Bool) (serious : Bool) := if pastDeadlineUncorrected then (if serious then 5000 else 3000) else 0

theorem abandonmentFineCondition (pastDeadlineUncorrected : Bool) (serious : Bool) (h₁ : pastDeadlineUncorrected = true) (h₂ : serious = true) :
    abandonmentFine pastDeadlineUncorrected serious = 5000 := by
  simp [abandonmentFine, *]

example : abandonmentFine true true = 5000 := by decide
example : abandonmentFine true false = 3000 := by decide

/- 原文
第十九条　违反本条例第十五条第一款规定，养犬人隐匿、转移肇事犬只的，由公安机关责令改正；拒不改正的，没收肇事犬只，吊销养犬登记。
-/

/- 拒不改正后果。隐匿或转移肇事犬只且拒不改正的，触发吊销登记。 -/
def incidentDogRegistrationRevoked (concealed : Bool) (transferred : Bool) (refusesCorrection : Bool) := (concealed || transferred) && refusesCorrection

theorem incidentDogRegistrationRevokedCondition (concealed : Bool) (transferred : Bool) (refusesCorrection : Bool) (h₁ : transferred = true) (h₂ : refusesCorrection = true) :
    incidentDogRegistrationRevoked concealed transferred refusesCorrection = true := by
  simp [incidentDogRegistrationRevoked, *]

example : incidentDogRegistrationRevoked false true true = true := by decide
example : incidentDogRegistrationRevoked false true false = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城市养犬管理条例»

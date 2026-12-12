import Std

/- 《宁夏回族自治区实施《中华人民共和国国防教育法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-03-26，施行日 2019-03-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb80da87151a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国国防教育法》办法»

/- 原文
第四条　县级以上人民政府应当将国防教育纳入国民经济和社会发展计划，在财政预算中保障国防教育所需的经费，并根据财政收入的增长逐步增加。
鼓励社会组织和个人捐助国防教育事业。
-/

/- 县级以上人民政府的计划与预算职责。将国防教育纳入发展计划，在财政预算中保障经费，并随财政收入增长逐步增加经费。 -/
def educationFundingCompliant
    (inDevelopmentPlan budgetProvided revenueGrew fundingIncreased : Bool) : Bool :=
  inDevelopmentPlan && budgetProvided && (!revenueGrew || fundingIncreased)

theorem revenueGrowthRequiresFundingIncrease (inDevelopmentPlan budgetProvided : Bool) :
    educationFundingCompliant inDevelopmentPlan budgetProvided true false = false := by
  cases inDevelopmentPlan <;> cases budgetProvided <;> rfl

example : educationFundingCompliant true true true true = true := rfl
example : educationFundingCompliant true true true false = false := rfl
example : educationFundingCompliant true true false false = true := rfl

/- 原文
第十七条　设区的市、县（市、区）国防教育委员会应当将本地区年度开展国防教育工作的情况，报送自治区国防教育委员会。
县级以上国防教育委员会应当建立和完善国防教育工作档案。
-/

/- 年度报送与工作档案。设区的市、县（市、区）国防教育委员会须报送年度工作情况，县级以上委员会须建立和完善档案。 -/
inductive ReportingCommittee where
  | autonomousRegion
  | districtCity
  | county

def educationRecordsCompliant
    (committee : ReportingCommittee) (reportsToRegion maintainsArchives : Bool) : Bool :=
  match committee with
  | .autonomousRegion => maintainsArchives
  | .districtCity | .county => reportsToRegion && maintainsArchives

theorem archivesAloneInsufficientForLocalCommittees :
    educationRecordsCompliant .districtCity false true = false ∧
    educationRecordsCompliant .county false true = false := ⟨rfl, rfl⟩

example : educationRecordsCompliant .county true true = true := rfl
example : educationRecordsCompliant .districtCity true false = false := rfl
example : educationRecordsCompliant .autonomousRegion false true = true := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国国防教育法》办法»

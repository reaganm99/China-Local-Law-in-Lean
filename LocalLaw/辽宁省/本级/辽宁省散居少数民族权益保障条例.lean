import Std

/- 《辽宁省散居少数民族权益保障条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2004-07-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省散居少数民族权益保障条例»

/- 原文
第二条　本条例所称散居少数民族，是指居住在本省自治县以外的少数民族和自治县内不是实行民族区域自治的少数民族。
-/

/- 散居少数民族的定义。以在本省居住、属于少数民族为前提，再区分自治县内外及是否实行民族区域自治 -/
def isDispersedMinority (residentOfLiaoning minority inAutonomousCounty regionallyAutonomous : Bool) : Bool :=
  residentOfLiaoning && minority && (!inAutonomousCounty || !regionallyAutonomous)

theorem autonomousMinorityExcluded (resident minority : Bool) :
    isDispersedMinority resident minority true true = false := by
  cases resident <;> cases minority <;> decide

example : isDispersedMinority true true true false = true := by decide
example : isDispersedMinority true true true true = false := by decide
example : isDispersedMinority false true false false = false := by decide

/- 原文
第十二条　在城市散居少数民族聚居的地区进行拆迁的，有关部门和拆迁人在作出拆迁决定前应当听取当地民族、宗教部门和当地散居少数民族居民代表的意见；拆迁应当尊重散居少数民族的习俗、宗教信仰和社会生活特点。
-/

/- 拆迁决定前的听取意见。城市散居少数民族聚居地区的拆迁须在作出决定前听取当地民族部门、宗教部门和居民代表的意见 -/
def consultationStepSatisfied
    (urbanConcentratedArea demolition heardEthnicOfficeBefore heardReligiousOfficeBefore
      heardResidentRepresentativesBefore : Bool) : Bool :=
  !(urbanConcentratedArea && demolition) ||
    (heardEthnicOfficeBefore && heardReligiousOfficeBefore && heardResidentRepresentativesBefore)

theorem consultationNeedsResidents (ethnicOffice religiousOffice : Bool) :
    consultationStepSatisfied true true ethnicOffice religiousOffice false = false := by
  cases ethnicOffice <;> cases religiousOffice <;> decide

example : consultationStepSatisfied true true true true true = true := by decide
example : consultationStepSatisfied true true true false true = false := by decide

/- 原文
第十八条　省、市属高等院校和中等专业学校招生时，对居住在自治县的散居少数民族考生，应当与实行民族区域自治的少数民族考生同等对待；对居住在自治县以外的散居少数民族考生，同等条件优先录取。
实行双语教学的民族学校考生报考普通高等学校，考试答卷可以按照国家规定使用本民族文字，录取时可以加分投档。
-/

/- 自治县外考生的同等条件优先录取。限省、市属高等院校或中等专业学校招生，在散居少数民族考生居住于自治县外且同等条件时适用 -/
def admissionPriority
    (coveredInstitution recruiting dispersedMinority outsideAutonomousCounty equalQualifications : Bool) : Bool :=
  coveredInstitution && recruiting && dispersedMinority && outsideAutonomousCounty && equalQualifications

theorem differentQualificationsExcludePriority
    (institution recruiting minority outsideCounty : Bool) :
    admissionPriority institution recruiting minority outsideCounty false = false := by
  simp [admissionPriority]

example : admissionPriority true true true true true = true := by decide
example : admissionPriority true true true false true = false := by decide

/- 原文
第二十一条　清真饮食习惯的少数民族人员较多的并需要集体就餐的单位，应当设立清真食堂或者清真灶，并配备有清真饮食习惯的少数民族炊管人员。
-/

/- 单位清真就餐的设置与配员。单位中有清真饮食习惯的少数民族人员较多且需要集体就餐时，应设清真食堂或清真灶并配备符合条文条件的炊管人员 -/
def halalCateringSatisfied
    (manyCoveredStaff collectiveMeal halalCanteen halalCookingStation qualifyingStaff : Bool) : Bool :=
  !(manyCoveredStaff && collectiveMeal) ||
    ((halalCanteen || halalCookingStation) && qualifyingStaff)

theorem halalCateringRequiresStaff (canteen cookingStation : Bool) :
    halalCateringSatisfied true true canteen cookingStation false = false := by
  simp [halalCateringSatisfied]

example : halalCateringSatisfied true true false true true = true := by decide
example : halalCateringSatisfied true true true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省散居少数民族权益保障条例»

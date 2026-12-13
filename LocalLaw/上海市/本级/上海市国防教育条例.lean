import Std

/- 《上海市国防教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-09-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
-/

namespace LocalLaw.«上海市».«上海市国防教育条例»

/- 原文
第五条　各级人民政府应当将国防教育工作纳入同级国民经济和社会发展规划，并将国防教育工作所需经费列入同级财政预算。
-/

/- 各级人民政府的同级规划与财政预算。工作纳入同级国民经济和社会发展规划，所需经费列入同级财政预算。 -/
def planningAndBudgetSatisfied (inSameLevelPlan inSameLevelBudget : Bool) : Bool :=
  inSameLevelPlan && inSameLevelBudget

theorem budget_alone_insufficient :
    planningAndBudgetSatisfied false true = false := by decide

example : planningAndBudgetSatisfied true true = true := by decide
example : planningAndBudgetSatisfied true false = false := by decide

end LocalLaw.«上海市».«上海市国防教育条例»


/- 《上海市国防教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-09-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
-/

namespace LocalLaw.«上海市».«本级».«上海市国防教育条例».Extra1

/- 原文
第一条　为了普及和加强国防教育，发扬爱国主义精神，增强公民国防观念，促进国防建设和社会主义精神文明建设，根据《中华人民共和国国防教育法》等有关法律、行政法规，结合本市实际情况，制定本条例。
-/

/- 立法目的。推动普及国防教育、爱国主义及精神文明建设。 -/
def publicEducationGoals1 (publicEducation promotesPatriotism publicCivicAwareness civilization : Bool) : Bool := publicEducation && promotesPatriotism && publicCivicAwareness && civilization
theorem publicEducationGoals1Positive : publicEducationGoals1 true true true true = true := rfl
example : publicEducationGoals1 true true true true = true := rfl
example : publicEducationGoals1 true true false true = false := rfl

/- 原文
第三条　本市通过开展国防教育，使公民增强国防观念，掌握国防基本知识，学习必要军事技能，激发爱国热情，自觉履行国防义务。
开展国防教育应当根据形势需要和实际情况，有针对性地设置教育内容。国防教育的基本内容包括国防理论、国防知识、国防历史、国防法规、国防形势与任务和国防技能等。
-/

/- 公民教育目标。公民教育增进国防观念及爱国意识，促进依法履行国防义务。 -/
def civicDefenseEducation3 (cityProgram civicAwareness patriotism civicDuty : Bool) : Bool := cityProgram && civicAwareness && patriotism && civicDuty
theorem civicDefenseEducation3Positive : civicDefenseEducation3 true true true true = true := rfl
example : civicDefenseEducation3 true true true true = true := rfl
example : civicDefenseEducation3 true true false true = false := rfl

/- 原文
第七条　上海警备区和区、县人民武装部负责民兵、预备役人员的国防教育。
驻沪人民解放军和人民武装警察部队根据国家和军队的有关规定，为有组织的国防教育活动选派军事教员，提供必要的军事训练场地、设施以及其他便利条件。
按照国家和军队有关规定批准开放的军营，可以在国庆节、中国人民解放军建军节和全民国防教育日向社会开放。
-/

/- 行政责任。法定部门承担指定对象的国防教育职责。 -/
def publicEducationAdministrativeAssignment7 (shanghaiGarrison districtCountyArmedDepartment militia reservist educationalResponsibility : Bool) : Bool := (shanghaiGarrison || districtCountyArmedDepartment) && (militia || reservist) && educationalResponsibility
theorem publicEducationAdministrativeAssignment7Positive : publicEducationAdministrativeAssignment7 false true false true true = true := rfl
example : publicEducationAdministrativeAssignment7 false true false true true = true := rfl
example : publicEducationAdministrativeAssignment7 false true false false true = false := rfl

/- 原文
第十八条　图书馆、博物馆、科技馆、纪念馆、美术馆、文化馆（站）、工人文化宫、青少年活动中心等应当根据自身特点和社会需求，通过举办讲座、展览展示、播放视听资料等方式，开展国防教育活动。
鼓励在公共绿地、城市广场等公共场所，结合整体布局和要求，设置国防教育题材的城市雕塑等。
-/

/- 全文。所列公共文化机构依自身特点和社会需求开展公开教育活动。 -/
def publicVenueEducation18 (eligibleCulturalVenue respondsToPublicNeeds lecture exhibition audiovisual : Bool) : Bool := eligibleCulturalVenue && respondsToPublicNeeds && (lecture || exhibition || audiovisual)
theorem publicVenueEducation18Positive : publicVenueEducation18 true true false true false = true := rfl
example : publicVenueEducation18 true true false true false = true := rfl
example : publicVenueEducation18 false false false true false = false := rfl

/- 原文
第二十三条　市国防教育办公室应当会同市教育、人力资源社会保障、文广影视、新闻出版等部门，根据《全民国防教育大纲》的要求，针对不同教育对象的特点，组织编制或者开发相应的国防教育教材、国防知识读本、国防教育音像制品和网络教育资源等。
-/

/- 行政组织。市国防教育办公室会同有关机关依大纲和受众特点组织公共教育资料。 -/
def publicEducationResources23 (municipalOffice relevantDepartments followsNationalOutline adaptsToAudience : Bool) : Bool := municipalOffice && relevantDepartments && followsNationalOutline && adaptsToAudience
theorem publicEducationResources23Positive : publicEducationResources23 true true true true = true := rfl
example : publicEducationResources23 true true true true = true := rfl
example : publicEducationResources23 true true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市国防教育条例».Extra1


/- 《上海市国防教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2012-09-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
-/

namespace LocalLaw.«上海市».«本级».«上海市国防教育条例».Extra13

/- 原文
第十三条　民兵、预备役人员的国防教育应当结合政治教育和组织整顿、军事训练、执行勤务以及重大节日、纪念日活动进行；在集中军事训练期间，安排国防教育课程的时间不少于政治教育总时间的百分之二十。
-/

/- 规定期间民兵、预备役人员的国防教育课程课时比例。在条定集中期间，以同一时间单位计算该期间两个课时数，政治教育总时数为正，国防教育课程时间至少占该总时数百分之二十 -/
def defenseCourseTimeCheck
    (coveredPersonnel inStatutoryPeriod : Bool)
    (defenseCourseTime politicalEducationTotal : Nat) : Option Bool :=
  if coveredPersonnel && inStatutoryPeriod then
    some (decide (0 < politicalEducationTotal ∧
      politicalEducationTotal ≤ 5 * defenseCourseTime))
  else none

theorem exactOneFifthMeetsCourseTimeMinimum (courseTime : Nat) (positive : 0 < courseTime) :
    defenseCourseTimeCheck true true courseTime (5 * courseTime) = some true := by
  simp [defenseCourseTimeCheck, Nat.mul_pos (by decide : 0 < 5) positive]

example : defenseCourseTimeCheck true true 20 100 = some true := by decide
example : defenseCourseTimeCheck true true 19 100 = some false := by decide
example : defenseCourseTimeCheck true true 25 0 = some false := by decide
example : defenseCourseTimeCheck true false 19 100 = none := by decide

end LocalLaw.«上海市».«本级».«上海市国防教育条例».Extra13

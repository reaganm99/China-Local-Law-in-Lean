import Std

/- 《宁波市中等职业教育条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例»

/- 原文
第二十条　中等职业学校实行校长负责制。
校长的任期一般为三至四年，可以连任。
-/

/- 校长通常任期。校长通常任期为三至四年，连任不改变通常任期期限 -/
def ordinaryPrincipalTerm (years : Nat) : Prop := 3 ≤ years ∧ years ≤ 4
theorem ordinaryPrincipalTermYears (years : Nat) :
    ordinaryPrincipalTerm years ↔ years = 3 ∨ years = 4 := by
  unfold ordinaryPrincipalTerm
  omega
example : ordinaryPrincipalTerm 4 := by unfold ordinaryPrincipalTerm; decide
example : ¬ ordinaryPrincipalTerm 5 := by unfold ordinaryPrincipalTerm; decide

/- 原文
第二十二条　中等职业学校的教师应热爱教育事业，具有良好的师德修养，为人师表。
中等职业学校的文化和专业理论教师，应具有大学本科毕业及其以上学历。专业理论教师还应具有本专业的生产、业务实践能力。
实习、实验指导教师应具有中等职业学校毕业及其以上学历，并具有相应的技术业务水平。
不具有规定学历的现任教师，应按照国家规定，通过进修在规定期限内取得合格学历。
-/

/- 专业理论教师学历和实践条件。专业理论教师须具备本科及以上学历并具有本专业生产、业务实践能力 -/
def theoryTeacherEducationAndPractice (degreeAtLeastBachelor hasPractice : Bool) : Prop :=
  degreeAtLeastBachelor = true ∧ hasPractice = true
theorem practiceDoesNotReplaceDegree (hasPractice : Bool) :
    ¬ theoryTeacherEducationAndPractice false hasPractice := by
  simp [theoryTeacherEducationAndPractice]
example : theoryTeacherEducationAndPractice true true := by
  unfold theoryTeacherEducationAndPractice
  decide
example : ¬ theoryTeacherEducationAndPractice true false := by
  unfold theoryTeacherEducationAndPractice
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例»


/- 《宁波市中等职业教育条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-08-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例».Extra6

/- 原文
第六条　有关部门和企业事业组织应执行国家关于"先培训、后就业"的就业制度，优先录用和聘用专业对口或专业相近的中等职业学校毕业生。
-/

/- 专业对口或相近毕业生的优先录聘。有关部门和企事业组织优先录聘专业对口或专业相近的中等职业学校毕业生 -/
def vocationalGraduateHiringPreference (coveredEmployer vocationalGraduate matchingSpecialty similarSpecialty : Bool) : Bool :=
  coveredEmployer && vocationalGraduate && (matchingSpecialty || similarSpecialty)

theorem vocationalGraduateHiringPreferenceBoundary :
    vocationalGraduateHiringPreference true true true true = true ∧ vocationalGraduateHiringPreference true false true true = false := by decide

example : vocationalGraduateHiringPreference true true true true = true := by decide
example : vocationalGraduateHiringPreference true false true true = false := by decide

/- 原文
第二十三条　中等职业学校可聘请符合条件的在职或离退休科技人员、技能突出的人员担任兼职或专职教师。
科技人员在完成本职工作前提下，可在中等职业学校兼职和兼课。
-/

/- 科技人员兼职兼课条件。科技人员完成本职工作的前提下可在中职学校兼职或兼课 -/
def scientistPartTimeTeaching (scienceProfessional primaryWorkCompleted vocationalSchool : Bool) : Bool :=
  scienceProfessional && primaryWorkCompleted && vocationalSchool

theorem scientistPartTimeTeachingBoundary :
    scientistPartTimeTeaching true true true = true ∧ scientistPartTimeTeaching true true false = false := by decide

example : scientistPartTimeTeaching true true true = true := by decide
example : scientistPartTimeTeaching true true false = false := by decide

/- 原文
第二十四条　中等职业学校的教师可根据国家有关规定和工作需要，评聘现岗位的专业技术职务，并可通过参加全国统考，获得其他专业技术资格。
-/

/- 教师取得其他专业资格的考试途径。中职教师可通过参加全国统考取得其他专业技术资格 -/
def vocationalTeacherQualificationRoute (vocationalTeacher nationalUnifiedExamRoute : Bool) : Bool :=
  vocationalTeacher && nationalUnifiedExamRoute

theorem vocationalTeacherQualificationRouteBoundary :
    vocationalTeacherQualificationRoute true true = true ∧ vocationalTeacherQualificationRoute true false = false := by decide

example : vocationalTeacherQualificationRoute true true = true := by decide
example : vocationalTeacherQualificationRoute true false = false := by decide

/- 原文
第二十六条　中等职业学校主要招收已完成九年制义务教育的毕（结）业生，学制一般为三年，少数专业经批准可适当缩短或延长。
-/

/- 主要招生对象和通常学制。主要招收已完成九年义务教育的毕结业生，学制通常三年，少数专业经批准可变更 -/
def standardVocationalStudyTerm (vocationalSchool completedCompulsoryEducation threeYearTerm approvedExceptionalProgram : Bool) : Bool :=
  vocationalSchool && completedCompulsoryEducation && (threeYearTerm || approvedExceptionalProgram)

theorem standardVocationalStudyTermBoundary :
    standardVocationalStudyTerm true true true true = true ∧ standardVocationalStudyTerm true false true true = false := by decide

example : standardVocationalStudyTerm true true true true = true := by decide
example : standardVocationalStudyTerm true false true true = false := by decide

/- 原文
第三十条　中等职业教育所需的经费，通过各级人民政府拨款，行业组织、企业事业组织合理负担，办学单位自筹，受教育者缴费，校办产业创收，社会捐资等多种渠道筹集。
-/

/- 经费来源渠道。中等职业教育可通过政府拨款、相关行业企事业负担、办学单位自筹、受教育者交费、产业创收、社会捐资筹集 -/
def vocationalEducationFundingChannels (vocationalEducation publicAppropriation industryContribution schoolSelfFunding studentFees schoolBusinessIncome donation : Bool) : Bool :=
  vocationalEducation && (publicAppropriation || industryContribution || schoolSelfFunding || studentFees || schoolBusinessIncome || donation)

theorem vocationalEducationFundingChannelsBoundary :
    vocationalEducationFundingChannels true true true true true true true = true ∧ vocationalEducationFundingChannels false true true true true true true = false := by decide

example : vocationalEducationFundingChannels true true true true true true true = true := by decide
example : vocationalEducationFundingChannels false true true true true true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市中等职业教育条例».Extra6

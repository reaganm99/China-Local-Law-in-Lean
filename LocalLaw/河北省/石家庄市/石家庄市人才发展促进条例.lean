import Std

/- 《石家庄市人才发展促进条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例»

/- 原文
第十四条　市、县级人民政府应当鼓励高等院校、科研院所和企业自主或者以产学研用合作方式，建设各类研发机构。对认定为市级以上的重点实验室、技术创新中心和企业技术中心等研发机构，按照规定给予奖励；新建的院士工作站、博士后科研工作站和博士后科研流动站，经认定后按照规定给予资助。
科技、工信等相关部门应当建立研发机构与企业对接交流机制，促进科研成果及时转化。
-/

/- 研发机构奖励和科研工作站资助。市级以上认定的研发机构依规定获奖励，指定类型工作站或流动站须新建且经认定方依规定获资助 -/
def researchIncentives (researchBody municipalOrHigherRecognition eligibleStation
    newlyEstablished stationRecognized : Bool) : Bool × Bool :=
  (researchBody && municipalOrHigherRecognition,
    eligibleStation && newlyEstablished && stationRecognized)

theorem stationFundingNeedsNewAndRecognized
    (researchBody municipalOrHigherRecognition eligibleStation newlyEstablished stationRecognized : Bool)
    (h : (researchIncentives researchBody municipalOrHigherRecognition eligibleStation
      newlyEstablished stationRecognized).2 = true) :
    newlyEstablished = true ∧ stationRecognized = true := by
  cases newlyEstablished <;> cases stationRecognized <;> simp_all [researchIncentives]

example : researchIncentives false false true true true = (false, true) := by decide
example : researchIncentives true true true false true = (true, false) := by decide
example : researchIncentives true false true true false = (false, false) := by decide

/- 原文
第三十九条　市、县级住房和城乡建设部门在筹建保障房时应当考虑人才住房需求，为人才安居提供便利；鼓励各县（市、区）采取新建、购买、租赁和商品房配建、支持用人单位筹建等方式建设人才公寓。
引进的人才在本市就业创业的，按照规定给予购房补贴或者租房补助。对引进的高层次人才和产业急需特殊人才，按照规定给予安家费补助。
-/

/- 引进人才住房补助和安家费。引进人才在本市就业或创业的，依规定享有购房或租房补助。引进的高层次人才或产业急需特殊人才依规定享有安家费补助 -/
def talentHousingSupport (recruited locallyEmployed locallyStartingBusiness
    highLevel urgentlyNeeded : Bool) : Bool × Bool :=
  (recruited && (locallyEmployed || locallyStartingBusiness),
    recruited && (highLevel || urgentlyNeeded))

theorem settlingAllowanceNeedsRecruitmentAndCategory
    (recruited locallyEmployed locallyStartingBusiness highLevel urgentlyNeeded : Bool)
    (h : (talentHousingSupport recruited locallyEmployed locallyStartingBusiness
      highLevel urgentlyNeeded).2 = true) :
    recruited = true ∧ (highLevel = true ∨ urgentlyNeeded = true) := by
  simpa [talentHousingSupport] using h

example : talentHousingSupport true false true false false = (true, false) := by decide
example : talentHousingSupport true true false false true = (true, true) := by decide
example : talentHousingSupport false true true true true = (false, false) := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例»


/- 《石家庄市人才发展促进条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例».Extra8

/- 原文
第八条　每年11月6日为"石家庄人才日"。
-/

/- 人才日日期。每年十一月六日为石家庄人才日 -/
def shijiazhuangTalentDay (monthNovember daySix : Bool) : Bool :=
  monthNovember && daySix

theorem shijiazhuangTalentDayBoundary :
    shijiazhuangTalentDay true true = true ∧ shijiazhuangTalentDay true false = false := by decide

example : shijiazhuangTalentDay true true = true := by decide
example : shijiazhuangTalentDay true false = false := by decide

/- 原文
第十八条　人才或者团队以挂职兼职、技术咨询、项目合作、"周末工程师"等方式来本市工作或者创新创业的，按照规定享受本市相关人才政策待遇。
-/

/- 来市工作的团队和人才待遇。按列明方式来市工作或创新创业的人才团队按规定享受政策待遇 -/
def talentPolicyTreatment (talentOrTeam listedCooperationChannel workOrInnovationInCity meetsPolicy : Bool) : Bool :=
  talentOrTeam && listedCooperationChannel && workOrInnovationInCity && meetsPolicy

theorem talentPolicyTreatmentBoundary :
    talentPolicyTreatment true true true true = true ∧ talentPolicyTreatment true true true false = false := by decide

example : talentPolicyTreatment true true true true = true := by decide
example : talentPolicyTreatment true true true false = false := by decide

/- 原文
第二十一条　实施高层次人才培养计划，支持高层次人才参加海内外高端培训和学术交流等活动，加强各行业领军人才、核心技术研发人才培养和创新团队建设，提升人才自主创新能力。
-/

/- 高层次人才培养事项。支持高层次人才参与高端培训和学术交流 -/
def talentDevelopmentProgram (highLevelTalent advancedTraining academicExchange : Bool) : Bool :=
  highLevelTalent && (advancedTraining || academicExchange)

theorem talentDevelopmentProgramBoundary :
    talentDevelopmentProgram true true true = true ∧ talentDevelopmentProgram false true true = false := by decide

example : talentDevelopmentProgram true true true = true := by decide
example : talentDevelopmentProgram false true true = false := by decide

/- 原文
第二十七条　依托京津等地高等院校、科研院所以及重点企业等优质资源，通过合作办班、学术论坛、挂职交流等多种形式，培养符合本市经济社会发展需要的人才。
-/

/- 利用外地优质资源的人才培养。依托京津等优质资源，采用条列合作培养形式以适应本市发展需求 -/
def regionalTalentTraining (usesEligibleExternalResources jointClasses academicForum exchangePlacement alignsWithCityNeeds : Bool) : Bool :=
  usesEligibleExternalResources && (jointClasses || academicForum || exchangePlacement) && alignsWithCityNeeds

theorem regionalTalentTrainingBoundary :
    regionalTalentTraining true true true true true = true ∧ regionalTalentTraining true true true true false = false := by decide

example : regionalTalentTraining true true true true true = true := by decide
example : regionalTalentTraining true true true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例».Extra8

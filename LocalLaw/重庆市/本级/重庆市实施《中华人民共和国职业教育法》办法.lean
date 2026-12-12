import Std

/- 《重庆市实施《中华人民共和国职业教育法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b072096c64140
-/

namespace LocalLaw.«重庆市».«重庆市实施《中华人民共和国职业教育法》办法»

/- 原文
第七条　支持职业学校建立健全专业动态调整机制，将产业需求、市场供求、就业情况作为学校设置调整学科专业、确定培养规模的重要依据。
市教育部门应当优化专业设置程序，支持职业学校依法自主设置、调整专业。中等职业学校可以开设职业教育专业目录以外的专业，并按照规定备案；高等职业学校依照相关规定自主设置和调整高职专业，自主论证设置专业方向。
-/

/- 第二款中等职业学校开设目录外专业的备案要求。以是否为中等职业学校及拟开设专业是否在目录外识别该款备案场景。 -/
def catalogExternalProgramFiling (secondarySchool outsideCatalog : Bool) : Bool :=
  secondarySchool && outsideCatalog

theorem catalogExternalProgramRequiresFiling :
    catalogExternalProgramFiling true true = true := rfl

example : catalogExternalProgramFiling true true = true := rfl
example : catalogExternalProgramFiling true false = false := rfl
example : catalogExternalProgramFiling false true = false := rfl

/- 原文
第十一条　市教育部门应当会同有关部门推动不同层次职业教育有效贯通，建立不同层次职业教育专业设置、课程体系和培养方案衔接机制。推动中等职业学校与高等职业学校、应用型普通本科学校在培养周期长、技能要求高的专业领域开展五年制、七年制等人才贯通培养。
-/

/- 长周期高技能领域开展五年制或七年制贯通培养的列举情形。仅对条文明列的五年制、七年制方案建模，核对合作学校和专业条件。 -/
def listedIntegratedTraining
    (secondarySchool higherVocational appliedUndergraduate longCycle highSkill : Bool)
    (years : Nat) : Bool :=
  secondarySchool && (higherVocational || appliedUndergraduate) && longCycle &&
    highSkill && (years == 5 || years == 7)

theorem integratedTrainingSupportsListedYears (years : Nat)
    (h : years = 5 ∨ years = 7) :
    listedIntegratedTraining true false true true true years = true := by
  rcases h with rfl | rfl <;> rfl

example : listedIntegratedTraining true true false true true 5 = true := rfl
example : listedIntegratedTraining true false true true true 7 = true := rfl
example : listedIntegratedTraining true true false true false 5 = false := rfl

/- 原文
第二十三条　教育、人力资源社会保障等有关部门应当畅通供需信息渠道、整合各类资源，鼓励和支持职业学校开展社会服务。
支持有条件的职业学校独立举办或者联合企业、农村集体经济组织、行业协会等共同举办社区学院、田间学校、夜校、培训机构等，鼓励优质职业学校利用办学资源服务终身教育。
-/

/- 第二款支持有条件的职业学校举办所列社会服务机构。以符合举办条件、属于列举机构类型为前提，涵盖独立举办和与所列主体联合举办。 -/
def listedCommunityEducationSupport
    (eligibleSchool listedInstitution independent listedPartner : Bool) : Bool :=
  eligibleSchool && listedInstitution && (independent || listedPartner)

theorem listedCommunityEducationModesSupported (independent listedPartner : Bool)
    (h : independent = true ∨ listedPartner = true) :
    listedCommunityEducationSupport true true independent listedPartner = true := by
  rcases h with h | h
  · simp [listedCommunityEducationSupport, h]
  · simp [listedCommunityEducationSupport, h]

example : listedCommunityEducationSupport true true true false = true := rfl
example : listedCommunityEducationSupport true true false true = true := rfl
example : listedCommunityEducationSupport false true true false = false := rfl

/- 原文
第二十九条　职业学校、职业培训机构开展校企合作、提供社会服务或者以实习实训为目的举办企业、开展经营活动取得的收入，依法可以用于改善办学条件、支付劳动报酬、作为绩效工资来源或者奖励、资助、救助学生等。
-/

/- 条文明列的收入来源及用途。核对主体类型、依法使用、收入的列举来源和列举用途，将为实习实训举办企业、经营活动单列。 -/
def listedIncomeUse
    (eligibleInstitution lawfulUse cooperation socialService trainingBusiness listedPurpose : Bool) :
    Bool :=
  eligibleInstitution && lawfulUse && (cooperation || socialService || trainingBusiness) &&
    listedPurpose

theorem cooperationOrServiceIncomeMayFundListedUse (cooperation socialService : Bool)
    (h : cooperation = true ∨ socialService = true) :
    listedIncomeUse true true cooperation socialService false true = true := by
  rcases h with h | h
  · simp [listedIncomeUse, h]
  · simp [listedIncomeUse, h]

example : listedIncomeUse true true false false true true = true := rfl
example : listedIncomeUse true true false false false true = false := rfl
example : listedIncomeUse true false true false false true = false := rfl

end LocalLaw.«重庆市».«重庆市实施《中华人民共和国职业教育法》办法»

import Std

/- 《云南省西双版纳傣族自治州自然保护区管理条例》
西双版纳傣族自治州人民代表大会 · 索引公布日 2022-04-28，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«云南省西双版纳傣族自治州自然保护区管理条例»

/- 原文
第十条　自治州、县（市）人民政府应当在自然保护区设立管理机构，根据需要可以下设所（站），配备相应专业技术和管理人员，负责自然保护区的具体管理工作。其主要职责是：
（一）宣传贯彻执行有关法律法规和本条例；
（二）组织实施自然保护区的总体规划，制定自然保护区的各项管理制度；
（三）组织自然环境和自然资源调查，开展资源巡护和生态环境监测，并建立自然资源档案；
（四）开展自然保护的宣传、教育和科普等活动；
（五）探索合理利用、开发资源的途径，开展社区共管、生态补偿等活动；
（六）做好森林火灾的预防、扑救和林业有害生物的防治工作；
（七）规划和开展野生动物重要栖息地的保护与修复、重点保护对象的拯救保护工作；
（八）在不影响保护自然保护区的自然环境和自然资源的前提下，组织开展参观、旅游等活动。
-/

/- 管理机构设立、所站设置及参观旅游条件。自治州、县（市）政府应设机构并配备人员，所站依需要设置。参观旅游以不影响环境与资源保护为前提 -/
def reserveAdministrationCompliant
    (institution staff needsSubstation hasSubstation : Bool) : Bool :=
  institution && staff && (!hasSubstation || needsSubstation)

theorem substationDoesNotReplaceInstitution (staff : Bool) :
    reserveAdministrationCompliant false staff true true = false := rfl

example : reserveAdministrationCompliant true true false false = true := by decide
example : reserveAdministrationCompliant true true false true = false := by decide

def reserveVisitCanBeOrganized (environmentUnaffected resourcesUnaffected : Bool) : Bool :=
  environmentUnaffected && resourcesUnaffected

theorem protectingResourcesIsRequiredForVisit (environmentUnaffected : Bool) :
    reserveVisitCanBeOrganized environmentUnaffected false = false := by
  simp [reserveVisitCanBeOrganized]

example : reserveVisitCanBeOrganized true true = true := by decide
example : reserveVisitCanBeOrganized false true = false := by decide

/- 原文
第十三条　禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；但是，法律、行政法规另有规定的除外。
-/

/- 列举活动的空间条件及上位法例外。在保护区从事该条列举活动，法律或行政法规另有规定的适用例外 -/
def reserveProhibitionApplies (inReserve listed legalException regulationException : Bool) : Bool :=
  inReserve && listed && !(legalException || regulationException)

theorem statutoryExceptionDefeatsProhibition (a b c : Bool) : reserveProhibitionApplies a b true c = false := by
  simp [reserveProhibitionApplies]

example : reserveProhibitionApplies true true false false = true := by decide
example : reserveProhibitionApplies true true true false = false := by decide

/- 原文
第二十条　违反本条例规定的其他行为，依照有关法律法规的规定予以处罚。
-/

/- 其他违法行为的处罚依据。条例其他违法行为依有关法律法规规定予以处罚 -/
def otherViolationPunishable (isOtherOrdinanceViolation hasApplicablePenaltyBasis : Bool) : Bool :=
  isOtherOrdinanceViolation && hasApplicablePenaltyBasis

theorem otherViolationNeedsLegalBasis (v : Bool) : otherViolationPunishable v false = false := by
  simp [otherViolationPunishable]

example : otherViolationPunishable true true = true := by decide
example : otherViolationPunishable true false = false := by decide

/- 原文
第二十一条　妨碍自然保护区管理人员执行公务，殴打、伤害自然保护区管护人员或者对检举、揭发的公民打击报复的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚；情节严重，构成犯罪的，依法追究刑事责任。
-/

/- 刑事责任条件。列明行为情节严重且构成犯罪的，依法追究刑事责任 -/
def criminalLiabilityReferral (covered serious constitutesCrime : Bool) : Bool :=
  covered && serious && constitutesCrime

theorem seriousConductAloneDoesNotTriggerCriminalLiability (covered : Bool) :
    criminalLiabilityReferral covered true false = false := by
  simp [criminalLiabilityReferral]

example : criminalLiabilityReferral true true true = true := by decide
example : criminalLiabilityReferral false true true = false := by decide

/- 原文
第二十五条　本条例由自治州人民代表大会常务委员会负责解释。
-/

/- 条例解释机关。自治州人大常委会负责解释 -/
inductive ReserveInterpretingBody where
  | standingCommittee | prefecturalGovernment | managementAgency

def mayInterpretReserveRegulation : ReserveInterpretingBody → Bool
  | .standingCommittee => true
  | _ => false

theorem standingCommitteeInterpretsReserveRegulation :
    mayInterpretReserveRegulation .standingCommittee = true := rfl

example : mayInterpretReserveRegulation .standingCommittee = true := by decide
example : mayInterpretReserveRegulation .managementAgency = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«云南省西双版纳傣族自治州自然保护区管理条例»

import Std

/- 《迪庆藏族自治州乡村清洁条例》
迪庆藏族自治州人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州乡村清洁条例»

/- 原文
第四条　自治州、县（市）人民政府应当加强对乡村清洁工作的领导，将乡村清洁工作纳入国民经济和社会发展规划，所需经费列入同级财政预算，加强基础设施建设、运营和管理，建立健全考核评价机制。
-/

/- 自治州、县（市）人民政府规划、经费、设施及考核义务。对纳入发展规划、经费列入同级财政预算、加强设施建设运营管理、建立健全考核评价机制分别建模。 -/
def cleaningAdministration (planning localBudget facilities evaluation : Bool) : Bool :=
  planning && localBudget && facilities && evaluation

theorem same_level_budget_required (planning facilities evaluation : Bool) :
    cleaningAdministration planning false facilities evaluation = false := by
  simp [cleaningAdministration]

example : cleaningAdministration true true true true = true := by decide
example : cleaningAdministration true true false true = false := by decide

/- 原文
第七条　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度。鼓励通过“一事一议”等方式，确定保洁方式、保洁人员聘用、清洁费用收支等事项。宣传引导文明健康、绿色环保生活方式。
村（居）民委员会、村（居）民小组收取的清洁费应当专款专用，定期公布清洁费收支使用情况，接受群众监督。
-/

/- 第二款清洁费管理。对村（居）民委员会、村（居）民小组已收取清洁费的情形，合取专款专用、定期公布收支使用情况和接受群众监督。 -/
def collectedCleaningFeeManagement
    (earmarked periodicDisclosure publicOversight : Bool) : Bool :=
  earmarked && periodicDisclosure && publicOversight

theorem periodic_disclosure_required (earmarked publicOversight : Bool) :
    collectedCleaningFeeManagement earmarked false publicOversight = false := by
  simp [collectedCleaningFeeManagement]

example : collectedCleaningFeeManagement true true true = true := by decide
example : collectedCleaningFeeManagement true true false = false := by decide

end LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州乡村清洁条例»


/- 《迪庆藏族自治州乡村清洁条例》
迪庆藏族自治州人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州乡村清洁条例».Extra8

/- 原文
第八条　村（居）民委员会、村（居）民小组负责本区域内的清洁工作，组织本区域村（居）民开展村道路、广场、沟渠、河流、公厕等公共区域的环境整治和净化、绿化、美化、亮化工作。
-/

/- 村居组织的区域清洁及组织义务。村居委会或小组负责本区清洁并组织本区村居民整治和维护公共区域 -/
def villageCommitteePublicCleaning (committee residentsGroup ownArea publicArea organizesLocalResidents : Bool) : Bool :=
  (committee || residentsGroup) && ownArea && publicArea && organizesLocalResidents

theorem villageCommitteePublicCleaningBoundary :
    villageCommitteePublicCleaning true true true true true = true ∧ villageCommitteePublicCleaning true true true true false = false := by decide

example : villageCommitteePublicCleaning true true true true true = true := by decide
example : villageCommitteePublicCleaning true true true true false = false := by decide

/- 原文
第十九条　乡村集贸市场、公共活动场所、旅游景点、商店、餐馆、酒店等应当定期开展环境卫生保洁消杀工作，落实卫生防疫和灭杀老鼠、蟑螂、苍蝇、蚊子等病媒生物防治措施。
-/

/- 乡村场所定期保洁卫生职责。条列乡村场所应定期保洁消杀并落实卫生防疫措施 -/
def ruralVenueHygieneRequirement (listedRuralVenue periodicCleaning hygieneMeasuresImplemented : Bool) : Bool :=
  listedRuralVenue && periodicCleaning && hygieneMeasuresImplemented

theorem ruralVenueHygieneRequirementBoundary :
    ruralVenueHygieneRequirement true true true = true ∧ ruralVenueHygieneRequirement true true false = false := by decide

example : ruralVenueHygieneRequirement true true true = true := by decide
example : ruralVenueHygieneRequirement true true false = false := by decide

end LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州乡村清洁条例».Extra8

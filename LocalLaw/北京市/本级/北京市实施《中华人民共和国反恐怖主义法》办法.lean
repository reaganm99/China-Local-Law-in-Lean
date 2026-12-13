import Std

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
国家库镜像公布日 2023-07-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
仅核对所列罚款的金额区间。主体、行为、情节、是否处罚、适用档次及计量单位由外部确定。
按单位计罚时，输入为每单位金额。相同金额的不同处罚情形仍分别列出。
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法»

/- 原文 · 第三十六条
第三十六条　长途客运业务经营者、服务提供者违反本办法第十八条第二款规定，未在规定的配客站点上下旅客的，由交通运输管理部门责令改正，处一千元以上三千元以下罚款。
客运场站经营者违反本办法第十八条第三款规定的，由公安机关责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
-/

/-- 1 号「一千元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 99999, amount36 1 100000, amount36 1 300000, amount36 1 300001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十七条
第三十七条　小微型客车租赁业务经营者、服务提供者违反本办法第十九条第二款规定，未依法对承租人身份进行查验，或者对身份不明、拒绝身份查验的承租人提供服务的，由公安机关责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 9999999, amount37 1 10000000, amount37 1 50000000, amount37 1 50000001) =
    (false, true, true, false) := by decide

/- 原文 · 第三十九条
第三十九条　即时递送业务经营者、服务提供者违反本办法第二十八条规定的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。
-/

/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 9999999, amount39 1 10000000, amount39 1 50000000, amount39 1 50000001) =
    (false, true, true, false) := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法»


/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法».Extra4

/- 原文
第四条　反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。
-/

/- 依法履职和权利保障。分别检查依法进行、尊重保障人权及维护公民与组织合法权益 -/
def publicAuthorityRightsRequirements (lawful humanRightsRespected humanRightsProtected citizenInterestsProtected organizationInterestsProtected : Bool) : Bool :=
  lawful && humanRightsRespected && humanRightsProtected && citizenInterestsProtected && organizationInterestsProtected

theorem publicAuthorityRightsRequirementsRequiresOrganizationInterestsProtected (lawful humanRightsRespected humanRightsProtected citizenInterestsProtected : Bool) :
    publicAuthorityRightsRequirements lawful humanRightsRespected humanRightsProtected citizenInterestsProtected false = false := by
  simp [publicAuthorityRightsRequirements]

example : publicAuthorityRightsRequirements true true true true true = true := by decide
example : publicAuthorityRightsRequirements true true true true false = false := by decide

/- 原文
第五条　市、区反恐怖主义工作领导机构，在上级反恐怖主义工作领导机构的领导和指挥下，负责制定和组织实施反恐怖主义工作规划、预案、措施，建立健全跨部门情报信息工作机制，指挥对恐怖事件的应对处置，组织开展反恐怖主义宣传教育，加强专业队伍建设，监督反恐怖主义工作责任落实等工作。
市、区反恐怖主义工作领导机构的日常工作由其办事机构承担。
-/

/- 第二款日常工作的承担机构。市级或区级领导机构的日常工作由其办事机构承担 -/
inductive AdministrativeLevel where
  | city | district
  deriving DecidableEq

inductive AdministrativeOffice where
  | standingOffice (level : AdministrativeLevel)
  deriving DecidableEq

def routineWorkOffice (cityLevel : Bool) : AdministrativeOffice :=
  if cityLevel then .standingOffice .city else .standingOffice .district

theorem cityAndDistrictUseOwnOffice :
    routineWorkOffice true = .standingOffice .city ∧
      routineWorkOffice false = .standingOffice .district :=
  ⟨rfl, rfl⟩

example : routineWorkOffice true = .standingOffice .city := by decide
example : routineWorkOffice true ≠ .standingOffice .district := by decide

/- 原文
第十一条　市、区人民政府应当按照事权划分，建立健全反恐怖主义工作经费保障机制，将反恐怖主义工作经费列入本级财政预算。
-/

/- 分级财政责任。按事权划分建立经费保障机制并将经费列入本级财政预算 -/
def cityDistrictBudgetRequirements (responsibilityAllocationFollowed fundingMechanismEstablished ownLevelBudgetIncluded : Bool) : Bool :=
  responsibilityAllocationFollowed && fundingMechanismEstablished && ownLevelBudgetIncluded

theorem cityDistrictBudgetRequirementsRequiresOwnLevelBudgetIncluded (responsibilityAllocationFollowed fundingMechanismEstablished : Bool) :
    cityDistrictBudgetRequirements responsibilityAllocationFollowed fundingMechanismEstablished false = false := by
  simp [cityDistrictBudgetRequirements]

example : cityDistrictBudgetRequirements true true true = true := by decide
example : cityDistrictBudgetRequirements true true false = false := by decide

/- 原文
第二十二条　民用无人驾驶航空器系统销售者应当销售符合有关强制性国家标准的产品；对公安机关、国家安全机关开展有关调查工作予以协助配合。
-/

/- 第一分句销售条件。民用无人驾驶航空器系统销售者销售符合有关强制性国家标准的产品 -/
def droneSaleStandardOk (seller productMeetsMandatoryStandards : Bool) : Bool :=
  !seller || productMeetsMandatoryStandards

theorem sellerMustMeetMandatoryStandards :
    droneSaleStandardOk true false = false := rfl

example : droneSaleStandardOk true true = true := by decide
example : droneSaleStandardOk true false = false := by decide

/- 原文
第二十九条　互联网服务提供者应当依法落实网络安全、信息内容监督制度和安全技术防范措施，防止含有恐怖主义、极端主义内容的信息传播；发现含有恐怖主义、极端主义内容的信息的，应当立即停止传输，保存相关记录，删除相关信息，并向公安机关或者有关部门报告。
提供商品销售或者住宿、即时递送、机动车租赁等信息服务的互联网服务提供者，应当为公安机关、国家安全机关依法进行防范、调查恐怖活动，提供技术接口和解密等技术支持与协助。
公安机关、国家安全机关、有关部门和单位、个人在履行反恐怖主义工作职责、义务过程中知悉的个人隐私、个人信息、商业秘密、保密商务信息等，应当依法予以保密，不得泄露或者非法向他人提供。
-/

/- 第三款保密义务。履职或履行义务中知悉受保护信息的，应依法保密，不得泄露或非法提供 -/
def protectedInformationDutyOk (learnedInDuty protectedInformation preservedConfidence
    leaked providedUnlawfully : Bool) : Bool :=
  !(learnedInDuty && protectedInformation) ||
    (preservedConfidence && !leaked && !providedUnlawfully)

theorem protectedInformationLeakViolatesDuty (preserved unlawful : Bool) :
    protectedInformationDutyOk true true preserved true unlawful = false := by
  simp [protectedInformationDutyOk]

example : protectedInformationDutyOk true true true false false = true := by decide
example : protectedInformationDutyOk true true true false true = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法».Extra4


/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
北京市人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
-/

namespace LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法».Extra10

/- 原文
第十条　本市在国家反恐怖主义工作领导机构的指导下，建立反恐怖主义工作跨行政区域合作机制，加强与天津市、河北省以及有关省、自治区、直辖市的反恐怖主义工作沟通与合作，推动建立数据资源共享、情报信息互通、应对处置联动的工作机制，开展联合应急演练，增强反恐怖主义工作实效。
-/

/- 政府跨行政区合作的组织依据。北京市在国家有关工作领导机构指导下与所列省级行政区建立跨行政区合作机制 -/
inductive RegionalPublicAdministrationPartner where
  | tianjin | hebei | otherRelevantProvincialRegion | unrelated

def authorizedInterregionalCooperation (underNationalGuidance : Bool)
    (partner : RegionalPublicAdministrationPartner) (jointMechanismEstablished : Bool) : Bool :=
  underNationalGuidance && jointMechanismEstablished &&
    match partner with
    | .unrelated => false
    | _ => true

theorem interregionalCooperationAuthority :
    authorizedInterregionalCooperation true .hebei true = true ∧
    authorizedInterregionalCooperation false .hebei true = false := by decide

example : authorizedInterregionalCooperation true .otherRelevantProvincialRegion true = true := by decide
example : authorizedInterregionalCooperation true .unrelated true = false := by decide

/- 原文
第十二条　本市构建首都功能核心区等重点地区的一体化防控工作体系，落实反恐怖主义安全防范工作措施，加强智能防控系统建设，整合力量资源，开展常态化巡控，防范、化解涉恐风险隐患，强化日常基础工作，完善应急响应处置机制，确保重点地区安全。
-/

/- 指定重点地区的行政协调职责。北京市对依法指定的重点地区建立一体化工作机制并完善应急响应处置机制 -/
def integratedPublicAdministrationRequired (beijingAuthority designatedKeyArea : Bool)
    (integratedWorkMechanism emergencyResponseGovernance : Bool) : Bool :=
  beijingAuthority && designatedKeyArea && integratedWorkMechanism && emergencyResponseGovernance

theorem keyDistrictPublicAdministrationScope
    (work response : Bool) :
    integratedPublicAdministrationRequired true false work response = false := by
  simp [integratedPublicAdministrationRequired]

example : integratedPublicAdministrationRequired true true true true = true := by decide
example : integratedPublicAdministrationRequired true true true false = false := by decide

/- 原文
第二十七条　邮政、快递企业应当对客户身份进行查验和登记，按照规定对寄递物品采取过机安检、开封验视等安全防范措施，并登记物品信息。
邮政、快递企业应当在寄递物品处理场所配备安全检查设备，安排具备专门知识和技能的人员，对从外埠进入本市的寄递物品按照规定进行安全检查。
-/

/- 邮政快递企业身份及物品登记。邮政或快递企业应查验并登记客户身份并登记寄递物品信息 -/
inductive DeliveryBusiness where
  | postal | expressCourier | other

def deliveryRegistrationCompliant (business : DeliveryBusiness)
    (identityVerified customerRegistered itemRegistered : Bool) : Bool :=
  identityVerified && customerRegistered && itemRegistered &&
    match business with
    | .postal | .expressCourier => true
    | .other => false

theorem postalAndCourierRegistrationScope :
    deliveryRegistrationCompliant .postal true true true = true ∧
    deliveryRegistrationCompliant .expressCourier true true true = true := by decide

example : deliveryRegistrationCompliant .expressCourier true true true = true := by decide
example : deliveryRegistrationCompliant .postal true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市实施《中华人民共和国反恐怖主义法》办法».Extra10

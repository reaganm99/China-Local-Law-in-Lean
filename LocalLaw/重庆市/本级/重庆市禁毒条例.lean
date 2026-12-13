import Std

/- 《重庆市禁毒条例》
重庆市人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
-/

namespace LocalLaw.«重庆市».«本级».«重庆市禁毒条例»

/- 原文
第一条　为了预防和惩治毒品违法犯罪行为，教育和挽救吸毒人员，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、《戒毒条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。预防和惩治毒品违法犯罪、保护公众健康、维护社会秩序均为立法目的。 -/
def legalAims (preventionAndSanction health socialOrder : Bool) : Bool :=
  preventionAndSanction && health && socialOrder

theorem legalAims_criterion (preventionAndSanction health socialOrder : Bool) :
    legalAims preventionAndSanction health socialOrder = (preventionAndSanction && health && socialOrder) := rfl

example : legalAims true true true = true := rfl
example : legalAims false true true = false := rfl

/- 原文
第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。
-/

/- 其他管制品定义。其他麻醉药品或精神药品须受国家管制且能使人形成瘾癖才符合定义。 -/
def otherControlledDrug (narcoticOrPsychotropic nationallyControlled addictive : Bool) : Bool :=
  narcoticOrPsychotropic && nationallyControlled && addictive

theorem otherControlledDrug_criterion (narcoticOrPsychotropic nationallyControlled addictive : Bool) :
    otherControlledDrug narcoticOrPsychotropic nationallyControlled addictive = (narcoticOrPsychotropic && nationallyControlled && addictive) := rfl

example : otherControlledDrug true true true = true := rfl
example : otherControlledDrug false true true = false := rfl

/- 原文
第十一条　任何单位和个人发现毒品违法犯罪行为的，应当向当地人民政府或者公安机关举报。各级公安机关应当建立毒品违法犯罪举报制度，依法保护举报人。
各级人民政府或者有关部门应当对举报毒品违法犯罪、经查证属实的人员以及在禁毒工作中有突出贡献的单位和个人，给予表彰和奖励。
-/

/- 举报受理机关。发现毒品违法犯罪可向当地政府或公安机关履行举报义务。 -/
def reportRecipient (localGovernment publicSecurity : Bool) : Bool :=
  localGovernment || publicSecurity

theorem reportRecipient_criterion (localGovernment publicSecurity : Bool) :
    reportRecipient localGovernment publicSecurity = (localGovernment || publicSecurity) := rfl

example : reportRecipient true false = true := rfl
example : reportRecipient false false = false := rfl

/- 原文
第十六条　娱乐场所、旅馆、会所、洗浴等经营服务场所应当在本场所的显要位置张贴禁毒警示标牌，公布举报电话，对本场所从业人员进行毒品预防教育培训，落实禁毒防范措施，预防毒品违法犯罪行为在本场所内发生。
-/

/- 服务场所告示。有关经营服务场所应于显要位置张贴警示标牌并公布举报电话。 -/
def venueNotice (prominentSigns reportNumberPublic : Bool) : Bool :=
  prominentSigns && reportNumberPublic

theorem venueNotice_criterion (prominentSigns reportNumberPublic : Bool) :
    venueNotice prominentSigns reportNumberPublic = (prominentSigns && reportNumberPublic) := rfl

example : venueNotice true true = true := rfl
example : venueNotice false true = false := rfl

/- 原文
第十七条　未成年人的父母或者其他监护人应当对未成年人进行毒品危害教育，防止其吸食、注射毒品或者进行其他毒品违法犯罪活动。家庭成员有吸食、注射毒品行为的，家庭其他成员应当予以制止，并帮助其戒毒。
-/

/- 监护人教育。未成年人的父母或其他监护人负有毒品危害教育义务。 -/
def educationDuty (parent otherGuardian : Bool) : Bool :=
  parent || otherGuardian

theorem educationDuty_criterion (parent otherGuardian : Bool) :
    educationDuty parent otherGuardian = (parent || otherGuardian) := rfl

example : educationDuty true false = true := rfl
example : educationDuty false false = false := rfl

/- 原文
第二十条　禁止在销售的食品中添加罂粟壳、罂粟籽、罂粟苗等毒品、毒品原植物（含种子、幼苗）及其制品。
-/

/- 销售食品添加禁令。销售食品不得添加属于条文所列范围的物质。 -/
def foodAdditionProhibited (foodSold coveredSubstanceAdded : Bool) : Bool :=
  foodSold && coveredSubstanceAdded

theorem foodAdditionProhibited_criterion (foodSold coveredSubstanceAdded : Bool) :
    foodAdditionProhibited foodSold coveredSubstanceAdded = (foodSold && coveredSubstanceAdded) := rfl

example : foodAdditionProhibited true true = true := rfl
example : foodAdditionProhibited false true = false := rfl

/- 原文
第二十一条　从事易制毒化学品、麻醉药品和精神药品的生产、经营、运输、储存、使用的单位，应当严格执行国家有关规定，依法规范和落实内部管理制度，防止易制毒化学品、麻醉药品和精神药品流入非法渠道。
-/

/- 内部管理义务。从事相关活动的单位应依法规范和落实内部管理制度。 -/
def internalControl (standardizedRules implementedRules : Bool) : Bool :=
  standardizedRules && implementedRules

theorem internalControl_criterion (standardizedRules implementedRules : Bool) :
    internalControl standardizedRules implementedRules = (standardizedRules && implementedRules) := rfl

example : internalControl true true = true := rfl
example : internalControl false true = false := rfl

/- 原文
第二十三条　药品生产、批发企业销售含麻黄碱类复方制剂，应当对购买方资质证明材料、采购人员身份证明等进行核对，经核对无误后方可销售。
药品生产、批发企业发现出售的含麻黄碱类复方制剂被用于非法目的的，应当立即停止销售，并向公安机关或者食品药品监督管理部门报告。
药品生产、批发企业应当依法销毁有效期届满的含麻黄碱类复方制剂，食品药品监督管理部门依法对销毁情况进行监督。
-/

/- 销售核对条件。药品生产、批发企业销售所述制剂前须核对购买方资质和采购人员身份证明。 -/
def preSaleChecks (purchaserQualifications purchaserAgentIdentity : Bool) : Bool :=
  purchaserQualifications && purchaserAgentIdentity

theorem preSaleChecks_criterion (purchaserQualifications purchaserAgentIdentity : Bool) :
    preSaleChecks purchaserQualifications purchaserAgentIdentity = (purchaserQualifications && purchaserAgentIdentity) := rfl

example : preSaleChecks true true = true := rfl
example : preSaleChecks false true = false := rfl

/- 原文
第二十六条　网络信息服务提供者发现利用网络进行毒品违法犯罪活动的，应当及时向公安机关报告。
-/

/- 网络服务提供者举报。网络信息服务提供者发现网上毒品违法犯罪，应及时向公安机关报告。 -/
def onlineReportingDuty (networkServiceProvider discoversOnlineDrugOffense : Bool) : Bool :=
  networkServiceProvider && discoversOnlineDrugOffense

theorem onlineReportingDuty_criterion (networkServiceProvider discoversOnlineDrugOffense : Bool) :
    onlineReportingDuty networkServiceProvider discoversOnlineDrugOffense = (networkServiceProvider && discoversOnlineDrugOffense) := rfl

example : onlineReportingDuty true true = true := rfl
example : onlineReportingDuty false true = false := rfl

/- 原文
第四十六条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人申请，并经登记，可以参加戒毒药物维持治疗。登记参加戒毒药物维持治疗的戒毒人员的信息应当及时报公安机关备案。
-/

/- 登记手续。仅涵盖本人申请并经登记的程序条件。 -/
def registrationProcedure (personalApplication registered : Bool) : Bool :=
  personalApplication && registered

theorem registrationProcedure_criterion (personalApplication registered : Bool) :
    registrationProcedure personalApplication registered = (personalApplication && registered) := rfl

example : registrationProcedure true true = true := rfl
example : registrationProcedure false true = false := rfl

/- 原文
第四十七条　卫生、公安、食品药品监督管理等主管部门应当按照各自职责对戒毒药物维持治疗机构开展戒毒药物维持治疗情况进行监督管理。
戒毒药物维持治疗机构发现接受药物维持治疗人员在治疗期间又吸食、注射毒品的，应当及时向公安机关报告。
参加戒毒药物维持治疗的戒毒人员因涉嫌违法犯罪被公安机关限制人身自由的，公安机关应当及时通知戒毒药物维持治疗机构。
-/

/- 主管部门监督。仅涵盖卫生、公安、食品药品监督管理主管部门的职责分类。 -/
def oversightAuthority (health publicSecurity foodDrugRegulator : Bool) : Bool :=
  health || publicSecurity || foodDrugRegulator

theorem oversightAuthority_criterion (health publicSecurity foodDrugRegulator : Bool) :
    oversightAuthority health publicSecurity foodDrugRegulator = (health || publicSecurity || foodDrugRegulator) := rfl

example : oversightAuthority true false false = true := rfl
example : oversightAuthority false false false = false := rfl

/- 原文
第五十一条　药品生产、批发企业未履行核实手续而销售含麻黄碱类复方制剂的，由食品药品监督管理部门给予警告，责令改正；拒不改正的，处五千元以上一万元以下罚款。
药品生产、批发企业发现出售的麻黄碱类复方制剂用于非法目的而未立即停止销售的，或者未向公安机关或者食品药品监督管理部门报告的，由食品药品监督管理部门给予警告；造成严重后果的，处五千元以上一万元以下罚款。
药品生产、批发企业未按规定销毁有效期届满的含麻黄碱类复方制剂的，由食品药品监督管理部门给予警告，并责令限期改正；逾期不改正的，处五千元以上一万元以下罚款。
-/

/- 拒不改正后的罚款。企业未经核实销售且拒不改正时触发首款罚款。 -/
def fineAfterRefusal (saleWithoutChecks refusalToCorrect : Bool) : Bool :=
  saleWithoutChecks && refusalToCorrect

theorem fineAfterRefusal_criterion (saleWithoutChecks refusalToCorrect : Bool) :
    fineAfterRefusal saleWithoutChecks refusalToCorrect = (saleWithoutChecks && refusalToCorrect) := rfl

example : fineAfterRefusal true true = true := rfl
example : fineAfterRefusal false true = false := rfl

/- 原文
第五十九条　公安、司法行政及有关主管部门的工作人员在禁毒工作中有下列行为之一，依法给予处分；构成犯罪的，依法追究刑事责任：
（一）包庇、纵容毒品违法犯罪人员的；
（二）对戒毒人员有体罚、虐待、侮辱等行为的；
（三）挪用、截留、克扣禁毒经费的；
（四）擅自处分查获的毒品或者扣押、查封、冻结的涉及毒品违法犯罪活动财物的；
（五）弄虚作假、隐瞒毒情的；
（六）发现非法种植毒品原植物，没有及时报告、制止、铲除的；
（七）违反规定办理解除强制隔离戒毒手续的；
（八）违法泄露戒毒人员个人隐私的；
（九）利用职务之便、索取、收受他人财物或者谋取不正当利益的；
（十）有其他滥用职权、玩忽职守或者徇私舞弊行为的。
-/

/- 保密与经费处分事由。违法泄露戒毒人员隐私或挪用、截留、克扣经费属于依法处分事由。 -/
def administrativeDiscipline (privacyBreach fundsMisconduct : Bool) : Bool :=
  privacyBreach || fundsMisconduct

theorem administrativeDiscipline_criterion (privacyBreach fundsMisconduct : Bool) :
    administrativeDiscipline privacyBreach fundsMisconduct = (privacyBreach || fundsMisconduct) := rfl

example : administrativeDiscipline true false = true := rfl
example : administrativeDiscipline false false = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市禁毒条例»


/- 《重庆市禁毒条例》
重庆市人民代表大会常务委员会 · 索引公布日 2012-11-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865fef424d3
-/

namespace LocalLaw.«重庆市».«本级».«重庆市禁毒条例».Extra18

/- 原文
第十八条　公安机关根据查缉毒品的需要，可以在交通要道、口岸以及飞机场、火车站、汽车站、码头、港口和物流集散地等场所设立检查站，对来往人员、物品、货物以及交通工具进行检查，交通运输、铁路、民用航空管理等部门及相关人员应当予以配合。
-/

/- 行政检查权限和部门配合。公安机关因法定需要可在规定场所实施检查，相关部门人员配合。仅核对权限与协助。 -/
def antiDrugInspectionCooperation (competentPublicSecurityAuthority statutoryNeed coveredLocation relatedDepartmentsAndPeopleCooperate : Bool) : Bool :=
  !(competentPublicSecurityAuthority && statutoryNeed && coveredLocation) || (relatedDepartmentsAndPeopleCooperate)
theorem antiDrugInspectionCooperationRequired (relatedDepartmentsAndPeopleCooperate : Bool) :
    antiDrugInspectionCooperation true true true relatedDepartmentsAndPeopleCooperate = true ↔ relatedDepartmentsAndPeopleCooperate = true := by
  simp [antiDrugInspectionCooperation]
example : antiDrugInspectionCooperation true true true true = true := by decide
example : antiDrugInspectionCooperation true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市禁毒条例».Extra18

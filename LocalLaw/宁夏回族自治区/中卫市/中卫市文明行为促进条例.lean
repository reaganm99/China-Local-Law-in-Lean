import Std

/- 《中卫市文明行为促进条例》
中卫市人民代表大会常务委员会 · 索引公布日 2020-09-29，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市文明行为促进条例»

/- 原文
第四条　市、县（区）精神文明建设工作机构统筹和指导本行政区域内文明行为促进工作。
-/

/- 文明行为促进职责。市、县区精神文明建设工作机构负责辖区内文明行为促进工作的统筹和指导。 -/
def civicWorkCoordinationDuty (designatedInstitution workInJurisdiction : Bool) : Bool :=
  designatedInstitution && workInJurisdiction

theorem civicWorkCoordinationDutyBoundary : civicWorkCoordinationDuty true true = true ∧ civicWorkCoordinationDuty true false = false := by decide

example : civicWorkCoordinationDuty true true = true := civicWorkCoordinationDutyBoundary.1
example : civicWorkCoordinationDuty true false = false := civicWorkCoordinationDutyBoundary.2

/- 原文
第十三条　在维护公共卫生方面，公民应当遵守以下行为规范：
（一）在公共场所咳嗽、打喷嚏时遮掩口鼻；
（二）在疫情防控期间，遵守公共防疫规范，支持和配合疫情防控工作；
（三）出现流行性、传染性等疾病症状时，做好自我防护，主动就医，如实提供有关情况，配合检验和治疗；
（四）聚餐时使用公筷公勺；
（五）不随地吐痰、便溺，不乱扔果皮（壳）、纸屑、烟蒂、包装制品、一次性餐（饮）具等废弃物；
（六）不在建筑物、构筑物的外墙、楼道、树木、电线杆等户外设施上随意涂写、刻画、张贴；
（七）遵守公共场所管理秩序，不在禁止吸烟的场所吸烟；
（八）遛犬牵引，及时清理犬只粪便，不携犬乘坐公共交通工具，不携犬进入市场、商场、饭店（馆）、医院、文化体育娱乐场所、展览馆、公园、公共绿地等公共场所（导盲犬除外）；
（九）定点、分类投放垃圾；
（十）文明如厕。
-/

/- 垃圾投放规范。公民投放垃圾应同时定点和分类。 -/
def sortedWasteDisposalCompliant (designatedPoint sorted : Bool) : Bool :=
  designatedPoint && sorted

theorem sortedWasteDisposalCompliantBoundary : sortedWasteDisposalCompliant true true = true ∧ sortedWasteDisposalCompliant true false = false := by decide

example : sortedWasteDisposalCompliant true true = true := sortedWasteDisposalCompliantBoundary.1
example : sortedWasteDisposalCompliant true false = false := sortedWasteDisposalCompliantBoundary.2

/- 原文
第十九条　在网络使用方面，公民应当遵守以下行为规范：
（一）文明互动，理性表达;
（二）不传播违反国家法律法规、危害国家安全、破坏国家统一、影响社会稳定、破坏民族团结和宗教和顺的有害信息；
（三）不造谣、不信谣、不传谣；
（四）不编发和传播虚假、淫秽、庸俗、封建迷信等不良信息;
（五）尊重他人权利，不以发帖、跟帖、转发、评论等方式攻击、侮辱、诽谤他人；
（六）不擅自泄露他人信息和隐私；
（七）不拨打骚扰电话、发送骚扰信息；
（八）不利用网络进行赌博、诈骗等违法活动。
-/

/- 网络使用规范。禁止擅自泄露他人信息和隐私，并禁止拨打骚扰电话、发送骚扰信息。 -/
def violatesSelectedOnlineNorms (unauthorizedDisclosure harassmentCall harassmentMessage : Bool) : Bool :=
  unauthorizedDisclosure || harassmentCall || harassmentMessage

theorem violatesSelectedOnlineNormsBoundary : violatesSelectedOnlineNorms false false true = true ∧ violatesSelectedOnlineNorms false false false = false := by decide

example : violatesSelectedOnlineNorms false false true = true := violatesSelectedOnlineNormsBoundary.1
example : violatesSelectedOnlineNorms false false false = false := violatesSelectedOnlineNormsBoundary.2

/- 原文
第二十一条　鼓励和倡导以下行为：
遵规守纪，诚信守约；
（二）怜孤助弱，见义勇为，见难帮扶，助人为乐；
（三）无偿献血，捐献造血干细胞、人体器官（组织）、遗体；
（四）节约水、电、气等公共资源；
（五）参与抢险救灾、应急救援、扶贫济困、社会公益等志愿活动；
（六）参与读书、健身活动；
（七）热爱劳动，爱岗敬业，尊重他人劳动以及劳动成果；
（八）家庭和睦，尊老爱幼，孝亲敬长，不实施家庭暴力；
（九）邻里友善，互帮互助；
（十）厉行节约，珍惜粮食，节俭用餐，杜绝餐饮浪费；
（十一）简办婚、丧事，不铺张浪费，不攀比彩礼、礼金，抵制高价彩礼；
（十二）厚养薄葬，绿色丧葬、文明祭祀；
（十三）予以鼓励和倡导的其他行为。
-/

/- 公共资源节约倡导。节约水、电、气均属于条文明列的倡导事项。 -/
def listedResourceConservation (savesWater savesPower savesGas : Bool) : Bool :=
  savesWater || savesPower || savesGas

theorem listedResourceConservationBoundary : listedResourceConservation false true false = true ∧ listedResourceConservation false false false = false := by decide

example : listedResourceConservation false true false = true := listedResourceConservationBoundary.1
example : listedResourceConservation false false false = false := listedResourceConservationBoundary.2

/- 原文
第三十六条　公安机关、自然资源、市场监督主管部门应当依法查处非法捕杀野生动物行为，全面禁止非法野生动物交易，革除滥食野生动物陋习。
-/

/- 野生动物行为查处。公安机关、自然资源和市场监督主管部门依法查处非法捕杀野生动物行为。 -/
def illegalWildlifeTakingEnforcement (listedAuthority illegalTaking : Bool) : Bool :=
  listedAuthority && illegalTaking

theorem illegalWildlifeTakingEnforcementBoundary : illegalWildlifeTakingEnforcement true true = true ∧ illegalWildlifeTakingEnforcement true false = false := by decide

example : illegalWildlifeTakingEnforcement true true = true := illegalWildlifeTakingEnforcementBoundary.1
example : illegalWildlifeTakingEnforcement true false = false := illegalWildlifeTakingEnforcementBoundary.2

/- 原文
第三十七条　公安机关、网信部门应当加强网络安全保护和监督管理，维护网络安全，净化网络环境，促进公民文明上网。
-/

/- 网络文明促进职责。公安机关和网信部门承担促进公民文明上网的职责。 -/
def civilInternetPromotionDuty (publicSecurity cyberspaceDepartment : Bool) : Bool :=
  publicSecurity || cyberspaceDepartment

theorem civilInternetPromotionDutyBoundary : civilInternetPromotionDuty false true = true ∧ civilInternetPromotionDuty false false = false := by decide

example : civilInternetPromotionDuty false true = true := civilInternetPromotionDutyBoundary.1
example : civilInternetPromotionDuty false false = false := civilInternetPromotionDutyBoundary.2

/- 原文
第三十九条　违反本条例，有关法律、法规已有处罚规定的，从其规定。
本条例规定的行政处罚，由公安机关、交通运输管理、城市管理或者综合执法等部门根据职责依法实施，或者由人民政府确定的行政机关依法实施。法律、法规另有规定的除外。
-/

/- 行政处罚依据顺序。其他法律法规已有处罚规定时从其规定。仅在无该情形且本条例规定处罚时进入本条例处罚分支。 -/
def usesLocalPenaltyRule (otherLawPenalty localPenalty : Bool) : Bool :=
  !otherLawPenalty && localPenalty

theorem usesLocalPenaltyRuleBoundary : usesLocalPenaltyRule false true = true ∧ usesLocalPenaltyRule true true = false := by decide

example : usesLocalPenaltyRule false true = true := usesLocalPenaltyRuleBoundary.1
example : usesLocalPenaltyRule true true = false := usesLocalPenaltyRuleBoundary.2

/- 原文
第四十三条　违反本条例第十七条第四项、第七项、第八项规定，以不当方式为电动车等电器设备充电，污损小区公物、公共设施，或者在楼道、小区公共区域堆放垃圾、存放杂物，占用绿地的，责令改正，拒不改正的，处五十元以上二百元以下罚款。\
违反本条例第十七条第九项规定，装修房屋、家庭聚会等产生噪声干扰他人正常生活的，给予警告，警告后不改正的，处二百元以上五百元以下罚款。\
-/

/- 噪声罚款。装修、聚会等噪声干扰他人正常生活，经警告仍不改正，罚款范围为二百元至五百元。 -/
def noiseFineAuthorized (disturbance warned uncorrected : Bool) (amount : Nat) : Bool :=
  disturbance && warned && uncorrected && decide (200 ≤ amount ∧ amount ≤ 500)

theorem noiseFineAuthorizedBoundary : noiseFineAuthorized true true true 200 = true ∧ noiseFineAuthorized true true true 199 = false := by decide

example : noiseFineAuthorized true true true 200 = true := noiseFineAuthorizedBoundary.1
example : noiseFineAuthorized true true true 199 = false := noiseFineAuthorizedBoundary.2

/- 原文
第四十五条　有下列情形之一，构成违反治安管理行为的，依法处理；构成犯罪的，依法追究刑事责任：
（一）违反本条例规定，拒不配合行政执法工作或者拒不执行行政处罚决定；
（二）威胁、侮辱、殴打行政执法人员或者劝阻人、投诉人、举报人。
-/

/- 行政执法拒绝行为的治安处理。违反条例拒不配合执法或拒不执行行政处罚决定，且构成违反治安管理行为的，依法处理。 -/
def refusalPublicOrderDisposition (violatesOrdinance refusesCooperation refusesDecision publicOrderViolation : Bool) : Bool :=
  violatesOrdinance && (refusesCooperation || refusesDecision) && publicOrderViolation

theorem refusalPublicOrderDispositionBoundary : refusalPublicOrderDisposition true true false true = true ∧ refusalPublicOrderDisposition true true false false = false := by decide

example : refusalPublicOrderDisposition true true false true = true := refusalPublicOrderDispositionBoundary.1
example : refusalPublicOrderDisposition true true false false = false := refusalPublicOrderDispositionBoundary.2

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市文明行为促进条例»

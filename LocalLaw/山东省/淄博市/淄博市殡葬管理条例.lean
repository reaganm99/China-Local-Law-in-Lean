import Std

/- 《淄博市殡葬管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2012-08-02，施行日 2012-08-02
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市殡葬管理条例»

/- 原文
第一条　为了加强殡葬管理，推进殡葬改革，促进社会主义精神文明建设，根据国务院《殡葬管理条例》，结合本市实际，制定本条例。\
-/

/- 立法目的。加强殡葬管理、推进改革及促进社会主义精神文明建设。 -/
def funeralPurpose (management reform civility : Bool) : Bool := management && reform && civility

theorem funeralPurpose_rule (management reform civility : Bool) :
    funeralPurpose management reform civility = (management && reform && civility) := rfl

example : funeralPurpose true true true = true := by decide
example : funeralPurpose true false true = false := by decide

/- 原文
第二条　本市行政区域内的殡葬活动、殡葬服务和管理，适用本条例。\
-/

/- 地域及事项。市行政区域内的殡葬活动、服务或管理在适用范围内。 -/
def funeralScope (inCity activity service management : Bool) : Bool := inCity && (activity || service || management)

theorem funeralScope_rule (inCity activity service management : Bool) :
    funeralScope inCity activity service management = (inCity && (activity || service || management)) := rfl

example : funeralScope true false true false = true := by decide
example : funeralScope false true true true = false := by decide

/- 原文
第三条　殡葬管理工作坚持实行火葬、破除丧葬陋俗、文明节俭办丧事的原则。\
尊重少数民族的丧葬习俗。自愿改革丧葬习俗的，他人不得干涉。\
-/

/- 自愿改革丧葬习俗。不得干涉他人自愿改革丧葬习俗。 -/
def interferenceProhibited (voluntaryReform interference : Bool) : Bool := voluntaryReform && interference

theorem interferenceProhibited_rule (voluntaryReform interference : Bool) :
    interferenceProhibited voluntaryReform interference = (voluntaryReform && interference) := rfl

example : interferenceProhibited true true = true := by decide
example : interferenceProhibited true false = false := by decide

/- 原文
第五条　市、区(县)人民政府应当制定殡葬设施建设规划，将新建和改建殡仪馆(含火葬场，下同)、公墓(含骨灰堂等骨灰安放设施，下同)等纳入城乡建设规划和土地利用计划。\
-/

/- 纳入相关规划。新建或改建设施纳入城乡建设规划和土地利用计划。 -/
def facilityPlan (newBuild renovation urbanRuralPlan landPlan : Bool) : Bool := (newBuild || renovation) && urbanRuralPlan && landPlan

theorem facilityPlan_rule (newBuild renovation urbanRuralPlan landPlan : Bool) :
    facilityPlan newBuild renovation urbanRuralPlan landPlan = ((newBuild || renovation) && urbanRuralPlan && landPlan) := rfl

example : facilityPlan false true true true = true := by decide
example : facilityPlan true false true false = false := by decide

/- 原文
第六条　建设殡葬设施应当根据全市殡葬设施建设规划，履行审批手续：\
（一）新建和改建殡仪馆，由市、区(县)民政部门会同有关部门提出方案，报同级人民政府审批；\
（二）农村为村民设置的公益性墓地应当经乡(镇)人民政府审核同意后，报区(县)民政部门审批；\
（三）建设经营性公墓，由区(县)民政部门会同有关部门提出方案，经市民政部门审核同意后，报省民政部门审批。\
-/

/- 经营性公墓审批。区县联合提出方案，市民政审核同意后报省民政审批。 -/
def commercialCemeteryApproval (districtProposal cityConsent provincialApproval : Bool) : Bool := districtProposal && cityConsent && provincialApproval

theorem commercialCemeteryApproval_rule (districtProposal cityConsent provincialApproval : Bool) :
    commercialCemeteryApproval districtProposal cityConsent provincialApproval = (districtProposal && cityConsent && provincialApproval) := rfl

example : commercialCemeteryApproval true true true = true := by decide
example : commercialCemeteryApproval true false true = false := by decide

/- 原文
第七条　禁止在下列区域建造坟墓：\
（一）耕地、林地；\
（二）城市公园、风景名胜区、文物保护区；\
（三）水库、河流堤坝附近和水源保护区；\
（四）铁路、公路主干线两侧500米内；\
（五）城市总体规划区内的建成区及村镇规划区范围内。\
前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的予以保留外，应当限期迁移或者深埋不留坟头。\
-/

/- 部分禁建区域。耕地、林地、城市公园、风景名胜区或文物保护区不得建造坟墓。 -/
def graveRestrictedArea (farmland forest park scenic cultural : Bool) : Bool := farmland || forest || park || scenic || cultural

theorem graveRestrictedArea_rule (farmland forest park scenic cultural : Bool) :
    graveRestrictedArea farmland forest park scenic cultural = (farmland || forest || park || scenic || cultural) := rfl

example : graveRestrictedArea false true false false false = true := by decide
example : graveRestrictedArea false false false false false = false := by decide

/- 原文
第八条　禁止建立和恢复宗族墓地和宗族祠堂。禁止建立寿穴。禁止在公墓以外建造坟墓、树立墓碑。\
-/

/- 公墓外禁止事项。禁止在公墓外建墓或立碑。 -/
def outsideCemetery (outside grave monument : Bool) : Bool := outside && (grave || monument)

theorem outsideCemetery_rule (outside grave monument : Bool) :
    outsideCemetery outside grave monument = (outside && (grave || monument)) := rfl

example : outsideCemetery true false true = true := by decide
example : outsideCemetery false true true = false := by decide

/- 原文
第九条　殡葬设备必须符合国家规定的技术标准，禁止制造、销售不符合国家技术标准的殡葬设备。\
禁止沿街露天经营摆放花圈等殡葬用品。\
-/

/- 设备质量限制。禁止制造或销售不符合国家技术标准的殡葬设备。 -/
def substandardEquipment (manufacture sale meetsStandard : Bool) : Bool := (manufacture || sale) && !meetsStandard

theorem substandardEquipment_rule (manufacture sale meetsStandard : Bool) :
    substandardEquipment manufacture sale meetsStandard = ((manufacture || sale) && !meetsStandard) := rfl

example : substandardEquipment false true false = true := by decide
example : substandardEquipment true true true = false := by decide

/- 原文
第十条　禁止制造销售封建迷信殡葬用品及棺材等土葬用品。\
-/

/- 用品产销禁令。禁止制造或销售条文列举的迷信殡葬用品及棺材等土葬用品。 -/
def prohibitedGoods (superstitious burial manufacture sale : Bool) : Bool := (superstitious || burial) && (manufacture || sale)

theorem prohibitedGoods_rule (superstitious burial manufacture sale : Bool) :
    prohibitedGoods superstitious burial manufacture sale = ((superstitious || burial) && (manufacture || sale)) := rfl

example : prohibitedGoods false true true false = true := by decide
example : prohibitedGoods true true false false = false := by decide

/- 原文
第十二条　殡葬活动不得妨碍社会公共秩序、危害公共安全、侵害他人合法权益，不得借机敛财、搞封建迷信活动。\
禁止在广场、学校、医院、住宅小区、城乡道路、林地搭设灵棚、停放遗体(医院太平间除外)和抛撒、焚烧祭祀品。\
-/

/- 一般活动约束。妨碍公共秩序、危害公共安全、侵害权益、借机敛财或搞封建迷信活动均属禁止。 -/
def funeralMisconduct (disorder endangersSafety infringes profiteering superstition : Bool) : Bool := disorder || endangersSafety || infringes || profiteering || superstition

theorem funeralMisconduct_rule (disorder endangersSafety infringes profiteering superstition : Bool) :
    funeralMisconduct disorder endangersSafety infringes profiteering superstition = (disorder || endangersSafety || infringes || profiteering || superstition) := rfl

example : funeralMisconduct false false true false false = true := by decide
example : funeralMisconduct false false false false false = false := by decide

/- 原文
第十三条　死者有亲属的，亲属是丧事承办人；死者有亲属又有工作单位的，单位应当协助丧事承办人办理丧事。死者没有亲属的，其生前工作单位或者临终居住地的村(居)民委员会是丧事承办人。\
-/

/- 单位协助义务。死者同时有亲属和工作单位时，单位应协助承办丧事。 -/
def employerAssistance (relatives employer : Bool) : Bool := relatives && employer

theorem employerAssistance_rule (relatives employer : Bool) :
    employerAssistance relatives employer = (relatives && employer) := rfl

example : employerAssistance true true = true := by decide
example : employerAssistance false true = false := by decide

/- 原文
第十四条　村(居)民委员会的殡葬服务组织应当帮助村(居)民文明节俭办丧事。\
-/

/- 村居殡葬服务组织义务。村居殡葬服务组织应帮助村居民文明节俭办丧事。 -/
def communityAssistance (communityFuneralGroup resident funeral : Bool) : Bool := communityFuneralGroup && resident && funeral

theorem communityAssistance_rule (communityFuneralGroup resident funeral : Bool) :
    communityAssistance communityFuneralGroup resident funeral = (communityFuneralGroup && resident && funeral) := rfl

example : communityAssistance true true true = true := by decide
example : communityAssistance false true true = false := by decide

/- 原文
第十五条　在本市死亡的，遗体应当就近就地火化。遗体火化时，正常死亡的，丧事承办人应当持国务院卫生行政部门规定的医疗机构或者死者所在村(居)民委员会出具的死亡证明；非正常死亡的，丧事承办人应当持公安机关或者司法机关出具的死亡证明。\
遗体火化后，殡仪馆应当向丧事承办人出具火化证明。\
-/

/- 火化证明出具。火化后殡仪馆应向丧事承办人出具火化证明。 -/
def cremationCertificate (cremated funeralHome organizer : Bool) : Bool := cremated && funeralHome && organizer

theorem cremationCertificate_rule (cremated funeralHome organizer : Bool) :
    cremationCertificate cremated funeralHome organizer = (cremated && funeralHome && organizer) := rfl

example : cremationCertificate true true true = true := by decide
example : cremationCertificate false true true = false := by decide

/- 原文
第十六条　丧事承办人应当自知道死者死亡之日起三日内通知殡葬服务单位将遗体运至殡仪馆。\
无名遗体、无主遗体由公安机关通知殡仪馆接运。涉及刑事案件的遗体由公安机关或者司法机关通知死者亲属或者殡仪馆接运。
涉及医疗事故死亡及捐献的遗体按照国家有关规定办理。\
-/

/- 通知期限。以知悉死亡后经过的日数检验三日内通知。 -/
def notificationTimely (elapsedDays : Nat) : Bool := elapsedDays ≤ 3

theorem notification_boundary : notificationTimely 3 = true ∧ notificationTimely 4 = false := by decide

example : notificationTimely 3 = true := by decide
example : notificationTimely 4 = false := by decide

/- 原文
第十七条　运送遗体应当采用封闭式专用设施，确保卫生，防止环境污染。\
遗体运送由殡仪馆或者乡(镇)、村殡葬服务组织承办。其他单位和个人不得从事以营利为目的的遗体运送业务。\
-/

/- 营利性运送主体。殡仪馆或乡镇、村殡葬服务组织以外的主体不得营利性运送。 -/
def forbiddenPaidTransport (paid funeralHome townshipGroup villageGroup : Bool) : Bool := paid && !(funeralHome || townshipGroup || villageGroup)

theorem forbiddenPaidTransport_rule (paid funeralHome townshipGroup villageGroup : Bool) :
    forbiddenPaidTransport paid funeralHome townshipGroup villageGroup = (paid && !(funeralHome || townshipGroup || villageGroup)) := rfl

example : forbiddenPaidTransport true false false false = true := by decide
example : forbiddenPaidTransport true false true false = false := by decide

/- 原文
第十八条　运至殡仪馆的遗体应当及时火化。对死因难以确定的遗体，经区(县)以上公安机关或者司法机关批准，可以暂缓火化，但存放时间一般不超过九十日。逾期不办理火化手续，又不续办暂缓火化手续的，经所在区(县)公安机关或者司法机关批准后予以火化。\
-/

/- 暂缓火化审批。死因难以确定时，暂缓火化须有区县以上公安机关或司法机关批准。 -/
def cremationDeferral (uncertainCause eligiblePoliceApproval eligibleJudicialApproval : Bool) : Bool := uncertainCause && (eligiblePoliceApproval || eligibleJudicialApproval)

theorem cremationDeferral_rule (uncertainCause eligiblePoliceApproval eligibleJudicialApproval : Bool) :
    cremationDeferral uncertainCause eligiblePoliceApproval eligibleJudicialApproval = (uncertainCause && (eligiblePoliceApproval || eligibleJudicialApproval)) := rfl

example : cremationDeferral true false true = true := by decide
example : cremationDeferral true false false = false := by decide

/- 原文
第十九条　少数民族公民死亡后，按照其丧葬习俗土葬的，应当在规定的地点埋葬。\
-/

/- 规定地点安葬。少数民族公民按丧葬习俗土葬的，应在规定地点安葬。 -/
def customaryBurialLocation (minority customaryBurial designatedLocation : Bool) : Bool := minority && customaryBurial && designatedLocation

theorem customaryBurialLocation_rule (minority customaryBurial designatedLocation : Bool) :
    customaryBurialLocation minority customaryBurial designatedLocation = (minority && customaryBurial && designatedLocation) := rfl

example : customaryBurialLocation true true true = true := by decide
example : customaryBurialLocation true true false = false := by decide

/- 原文
第二十一条　无名遗体火化后，骨灰超过一百八十日无人认领的，由殡仪馆按照无主骨灰处理。\
-/

/- 无名骨灰处理时限。超过一百八十日无人认领时由殡仪馆按无主骨灰处理。 -/
def unclaimedAshes (anonymous claimed : Bool) (days : Nat) : Bool :=
  anonymous && !claimed && decide (days > 180)

theorem unclaimed_boundary :
    unclaimedAshes true false 180 = false ∧ unclaimedAshes true false 181 = true := by decide

example : unclaimedAshes true false 181 = true := by decide
example : unclaimedAshes true false 180 = false := by decide

/- 原文
第二十二条　骨灰应当在殡仪馆或者经批准建设的经营性骨灰公墓、公益性墓地内安葬、存放。\
提倡采用播撒、植树葬、深埋不留坟头等方式处理骨灰。\
-/

/- 安葬存放场所。安葬存放场所在条文中包括殡仪馆或经批准的经营性骨灰公墓、公益性墓地。 -/
def approvedAshesSite (funeralHome approved commercial publicInterest : Bool) : Bool := funeralHome || (approved && (commercial || publicInterest))

theorem approvedAshesSite_rule (funeralHome approved commercial publicInterest : Bool) :
    approvedAshesSite funeralHome approved commercial publicInterest = (funeralHome || (approved && (commercial || publicInterest))) := rfl

example : approvedAshesSite false true false true = true := by decide
example : approvedAshesSite false false true false = false := by decide

/- 原文
第二十三条　购买经营性骨灰公墓墓穴(含骨灰存放格位，下同)的，应当持殡仪馆的火化证明。公益性墓地不得对村民以外的人员提供墓穴用地。\
禁止出售寿穴。禁止炒买炒卖墓穴。\
-/

/- 购买凭证。购买经营性骨灰公墓墓穴或格位需持殡仪馆火化证明。 -/
def commercialPlotEvidence (commercialPlot certificate : Bool) : Bool := commercialPlot && certificate

theorem commercialPlotEvidence_rule (commercialPlot certificate : Bool) :
    commercialPlotEvidence commercialPlot certificate = (commercialPlot && certificate) := rfl

example : commercialPlotEvidence true true = true := by decide
example : commercialPlotEvidence true false = false := by decide

/- 原文
第二十四条　严格限制墓穴占地面积和碑高。单穴占地不得超过零点八平方米，双穴占地不得超过一点二平方米，墓碑高不得超过零点八米。\
-/

/- 尺寸限制。面积用平方分米，碑高用分米，按单穴八十、双穴一百二十、碑高八比较。 -/
def plotSizeAllowed (double : Bool) (area height : Nat) : Bool :=
  decide (area ≤ (if double then 120 else 80)) && decide (height ≤ 8)

theorem plot_boundary :
    plotSizeAllowed true 120 8 = true ∧ plotSizeAllowed true 120 9 = false := by decide

example : plotSizeAllowed true 120 8 = true := by decide
example : plotSizeAllowed false 81 8 = false := by decide

/- 原文
第二十五条　在经营性骨灰公墓内安葬骨灰的，应当同公墓主办单位签订骨灰安葬协议，并一次性缴纳有关费用。缴费期按年计算，最长不超过二十年。期满仍需保留的，公墓主办单位应当在期满一百八十日前通知当事人办理继续使用手续；期满不办理的，按照无主墓处理。\
-/

/- 缴费期限。骨灰安葬费用缴费期按年计算，最长二十年。 -/
def paymentTermAllowed (years : Nat) : Bool := years ≤ 20

theorem fee_term_boundary : paymentTermAllowed 20 = true ∧ paymentTermAllowed 21 = false := by decide

example : paymentTermAllowed 20 = true := by decide
example : paymentTermAllowed 21 = false := by decide

/- 原文
第二十六条　殡葬服务单位工作人员应当遵守操作规程和职业道德，文明服务，不得利用工作之便索取财物，不得出具虚假证明。\
-/

/- 工作人员禁止事项。利用工作之便索财及出具虚假证明均属禁止。 -/
def funeralStaffMisconduct (solicits falseCertificate : Bool) : Bool := solicits || falseCertificate

theorem funeralStaffMisconduct_rule (solicits falseCertificate : Bool) :
    funeralStaffMisconduct solicits falseCertificate = (solicits || falseCertificate) := rfl

example : funeralStaffMisconduct true false = true := by decide
example : funeralStaffMisconduct false false = false := by decide

/- 原文
第二十七条　殡葬服务单位应当严格执行物价部门规定的收费标准，不得超范围、超标准收费。\
-/

/- 收费约束。收费须在物价部门规定的范围内且不超标准。 -/
def funeralFeeAllowed (withinScope withinStandard : Bool) : Bool := withinScope && withinStandard

theorem funeralFeeAllowed_rule (withinScope withinStandard : Bool) :
    funeralFeeAllowed withinScope withinStandard = (withinScope && withinStandard) := rfl

example : funeralFeeAllowed true true = true := by decide
example : funeralFeeAllowed true false = false := by decide

/- 原文
第二十九条　违反本条例，有下列情形之一的，由民政部门分别会同建设、土地管理、工商行政管理部门责令限期改正，没收违法所得，可以并处违法所得一倍以上三倍以下罚款：\
(一)未经批准擅自兴建殡葬设施的；\
(二)沿街露天经营摆放花圈等殡葬用品的；\
(三)制造销售封建迷信殡葬用品及棺材等土葬用品的；\
(四)墓穴面积和碑高超过规定标准的；\
(五)出售寿穴或者炒买炒卖墓穴的。\
前款第(一)项除按照规定予以处罚外，还应当责令恢复土地原状。\
-/

/- 恢复土地原状。擅自兴建设施的，除处罚外还应责令恢复土地原状。 -/
def restoreLand (constructsFacility approved : Bool) : Bool := constructsFacility && !approved

theorem restoreLand_rule (constructsFacility approved : Bool) :
    restoreLand constructsFacility approved = (constructsFacility && !approved) := rfl

example : restoreLand true false = true := by decide
example : restoreLand true true = false := by decide

/- 原文
第三十条　违反本条例，在广场、学校、医院、住宅小区、城乡道路、林地搭设灵棚或者停放遗体(医院太平间除外)的，由民政部门会同有关部门责令改正，可以处五十元以上三百元以下罚款。\
-/

/- 罚款区间。可处罚款金额五十至三百元，均含本数。 -/
def structureFine (yuan : Nat) : Bool := decide (50 ≤ yuan ∧ yuan ≤ 300)

theorem structure_fine_boundary : structureFine 50 = true ∧ structureFine 301 = false := by decide

example : structureFine 300 = true := by decide
example : structureFine 49 = false := by decide

/- 原文
第三十一条　违反本条例，擅自从事以营利为目的的遗体运送业务的，由民政部门会同交通等部门责令改正，没收违法所得，可以并处二百元以上五百元以下罚款。\
-/

/- 并处罚款区间。擅自营利运送遗体时，可并处二百至五百元的罚款，均含本数。 -/
def transportFine (yuan : Nat) : Bool := decide (200 ≤ yuan ∧ yuan ≤ 500)

theorem transport_fine_boundary : transportFine 200 = true ∧ transportFine 501 = false := by decide

example : transportFine 500 = true := by decide
example : transportFine 199 = false := by decide

/- 原文
第三十二条　违反本条例，有下列行为之一的，由民政部门责令限期改正；逾期不改正的，依法予以处理：\
（一）建立宗族墓地和宗族祠堂的；\
（二）在公墓以外建造坟墓、树立墓碑的；\
（三）将应当火化的遗体土葬的；\
（四）除夫妻健在一方、高龄老人、危重病人以外建立寿穴的。\
-/

/- 限期改正后的处理。对列举行为责令限期改正，逾期不改依法处理。 -/
def uncorrectedViolation (listed deadlinePassed corrected : Bool) : Bool := listed && deadlinePassed && !corrected

theorem uncorrectedViolation_rule (listed deadlinePassed corrected : Bool) :
    uncorrectedViolation listed deadlinePassed corrected = (listed && deadlinePassed && !corrected) := rfl

example : uncorrectedViolation true true false = true := by decide
example : uncorrectedViolation true true true = false := by decide

/- 原文
第三十三条　威胁、阻碍殡葬管理人员依法执行公务，扰乱殡葬服务单位工作秩序，故意毁坏殡葬设施或者侮辱、殴打殡葬工作人员，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。\
-/

/- 治安处罚条件。列举行为构成违反治安管理行为的，由公安机关依法给予治安管理处罚。 -/
def publicOrderPenalty (listed qualifies : Bool) : Bool := listed && qualifies

theorem publicOrderPenalty_rule (listed qualifies : Bool) :
    publicOrderPenalty listed qualifies = (listed && qualifies) := rfl

example : publicOrderPenalty true true = true := by decide
example : publicOrderPenalty true false = false := by decide

/- 原文
第三十四条　殡葬服务工作人员利用工作之便索取财物、出具虚假证明，或者违反服务规范造成重大事故的，由民政部门责令改正；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任。\
-/

/- 损失赔偿。工作人员实施列举的行为并造成损失时，依法赔偿。 -/
def funeralCompensation (listed loss : Bool) : Bool := listed && loss

theorem funeralCompensation_rule (listed loss : Bool) :
    funeralCompensation listed loss = (listed && loss) := rfl

example : funeralCompensation true true = true := by decide
example : funeralCompensation true false = false := by decide

/- 原文
第三十五条　民政部门及其工作人员在殡葬管理中徇私舞弊、索贿受贿、玩忽职守的，由有关部门对责任人给予行政处分；构成犯罪的，依法追究刑事责任。\
-/

/- 行政处分。民政部门及工作人员在殡葬管理中徇私舞弊、索贿受贿或玩忽职守的，对责任人给予处分。 -/
def funeralAdministrativeDiscipline (duringManagement favoritism bribery neglect : Bool) : Bool := duringManagement && (favoritism || bribery || neglect)

theorem funeralAdministrativeDiscipline_rule (duringManagement favoritism bribery neglect : Bool) :
    funeralAdministrativeDiscipline duringManagement favoritism bribery neglect = (duringManagement && (favoritism || bribery || neglect)) := rfl

example : funeralAdministrativeDiscipline true true false false = true := by decide
example : funeralAdministrativeDiscipline false true true true = false := by decide

/- 原文
第三十七条　本条例自2000年1月1日起施行
-/

/- 施行日。以年月日顺序编码比较原文施行日起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def originalFuneralCommencement (date : Nat) : Bool := date ≥ 20000101

theorem originalFuneralCommencement_boundary : originalFuneralCommencement 20000101 = true ∧ originalFuneralCommencement 19991231 = false := by decide

example : originalFuneralCommencement 20000101 = true := by decide
example : originalFuneralCommencement 19991231 = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市殡葬管理条例»


/- 《淄博市殡葬管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2012-08-02，施行日 2012-08-02
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市殡葬管理条例».Extra20

/- 原文
第二十条　患传染病死亡的，应当将遗体消毒后火化。患鼠疫、霍乱和炭疽病死亡的，遗体必须立即消毒，就近火化。\
少数民族公民患传染病死亡实行土葬的，必须按照规定消毒、深埋。\
-/

/- 因传染病死亡者的遗体处理制度及例外。传染病死亡原则火化，少数民族公民依法适用土葬时仍须遵守专门规定 -/
def infectiousDeathFuneralRegime (deathFromInfectiousDisease lawfullyEligibleMinorityBurial : Bool) : Bool :=
  deathFromInfectiousDisease && !lawfullyEligibleMinorityBurial

theorem infectiousDeathFuneralRegimeBoundary :
    infectiousDeathFuneralRegime true false = true ∧ infectiousDeathFuneralRegime true true = false := by decide

example : infectiousDeathFuneralRegime true false = true := by decide
example : infectiousDeathFuneralRegime true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市殡葬管理条例».Extra20

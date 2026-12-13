import Std

/- 《银川市公共安全监控报警系统管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2009-10-14，施行日 2009-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市公共安全监控报警系统管理条例»

/- 原文
第一条　为规范公共安全监控报警系统的建设、使用和管理，维护公共安全和社会治安秩序，根据有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在维护公共安全和社会治安秩序。 -/
def protectsPublicInterests1 (publicSafety publicOrder : Bool) : Bool :=
  publicSafety && publicOrder

theorem protectsPublicInterests1_applies : protectsPublicInterests1 true true = true := by decide

example : protectsPublicInterests1 true true = true := by decide
example : protectsPublicInterests1 true false = false := by decide

/- 原文
第五条　监控报警系统的建设和使用，不得泄露国家秘密和商业秘密，不得侵犯个人隐私及其他合法权益。
-/

/- 保密和权益保护。建设及使用时不得泄露国家或商业秘密、侵犯隐私或其他合法权益。 -/
def rightsSafeguardsMet5 (stateSecretLeak tradeSecretLeak privacyInvasion otherRightsInfringement : Bool) : Bool :=
  !(stateSecretLeak || tradeSecretLeak || privacyInvasion || otherRightsInfringement)

theorem rightsSafeguardsMet5_applies : rightsSafeguardsMet5 false false false false = true := by decide

example : rightsSafeguardsMet5 false false false false = true := by decide
example : rightsSafeguardsMet5 false true false false = false := by decide

/- 原文
第八条　下列涉及公共安全的场所和区域应当建设监控报警系统：
（一）武器、弹药，易燃、易爆、剧毒、放射性物品，易制毒化学品的生产、存放或者经营场所，以及实验、保藏传染性菌种、毒种的单位的重要部位；
（二）国家重点科研机构，集中存放重要档案资料的馆、库；
（三）博物馆、展览馆等集中陈列、存放重要文物、资料、贵重物品的场所和文物保护单位的重要部位；
（四）金库，货币、有价证券、票据的制造或者集中存放场所，票据、货币押运车辆，金融机构的营业和金融信息的运行、储存场所；
（五）国家机关，广播电台、电视台、通讯社，电信、邮政及大型能源动力、供水、排水、供电、供气等单位的重要部位或者经营场所；
（六）机场、车站、渡口、停车场的重要部位，高速公路、城市快速干线、城市道路，中心城镇的重要路段、路口、地下通道，大型桥梁的重要部位；
（七）旅馆、公共娱乐场所、互联网上网服务场所的大厅、通道、出入口等重要部位；
（八）大型物资储备单位、大中型商贸中心、商业街和大型农贸市场的重要部位；
（九）体育比赛场馆、公园、旅游景点、大型广场、医院、学校、幼儿园等公众活动和聚集场所的重要部位，住宅小区的出入口和周界；
（十）城市公共交通、客运车辆等公共交通工具及重要公交站点；
（十一）重点防洪排涝区域及其他重要水利工程设施；
（十二）法律、法规规定需要建设监控报警系统的其他场所和区域。
上款规定应当建设监控报警系统的场所和区域实行分级管理，具体范围和建设标准，由市公安机关制定。
-/

/- 管理权限。规定应当建设的场所实行分级管理，具体范围和标准由市公安机关制定。 -/
def administrativeDesignation8 (tieredManagement municipalPoliceSetsScope municipalPoliceSetsStandards : Bool) : Bool :=
  tieredManagement && municipalPoliceSetsScope && municipalPoliceSetsStandards

theorem administrativeDesignation8_applies : administrativeDesignation8 true true true = true := by decide

example : administrativeDesignation8 true true true = true := by decide
example : administrativeDesignation8 true false true = false := by decide

/- 原文
第十二条　城市拆迁改造需要移动、改建监控报警系统的设施、设备的，所需费用应当纳入城市拆迁改造预算。
-/

/- 拆迁改造预算。因城市拆迁改造需要移动或改建有关设施时，所需费用纳入拆迁改造预算。 -/
def budgetInclusionRequired12 (urbanRedevelopment relocation reconstruction : Bool) : Bool :=
  urbanRedevelopment && (relocation || reconstruction)

theorem budgetInclusionRequired12_applies : budgetInclusionRequired12 true false true = true := by decide

example : budgetInclusionRequired12 true false true = true := by decide
example : budgetInclusionRequired12 true false false = false := by decide

/- 原文
第二十二条　因维护公共安全和社会治安秩序的需要，公安机关可以对监控报警系统进行资源整合，有关单位和个人应当予以配合。
-/

/- 相关主体配合。为维护公共安全和社会治安秩序，公安机关实施资源整合时，有关单位和个人应配合。 -/
def cooperationRequired22 (publicOrderNeed policeIntegration relevantParty : Bool) : Bool :=
  publicOrderNeed && policeIntegration && relevantParty

theorem cooperationRequired22_applies : cooperationRequired22 true true true = true := by decide

example : cooperationRequired22 true true true = true := by decide
example : cooperationRequired22 true true false = false := by decide

/- 原文
第三十一条　公安机关和其他行政管理部门及其工作人员有下列情形之一的，由其上级机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）在监控报警系统的建设和管理中，指定产品的品牌和销售单位，指定设计、施工和维修单位的；
（二）不按规定审批或者使用监控报警系统及其信息资料的；
（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
-/

/- 指定交易对象的行政责任。行政管理部门及其工作人员指定产品品牌、销售单位或设计施工维修单位，是责令改正的事由。 -/
def designationCorrectionGround31 (designatedBrand designatedSeller designatedContractor : Bool) : Bool :=
  designatedBrand || designatedSeller || designatedContractor

theorem designationCorrectionGround31_applies : designationCorrectionGround31 false false true = true := by decide

example : designationCorrectionGround31 false false true = true := by decide
example : designationCorrectionGround31 false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市公共安全监控报警系统管理条例»


/- 《银川市公共安全监控报警系统管理条例》
银川市人民代表大会常务委员会 · 索引公布日 2009-10-14，施行日 2009-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市公共安全监控报警系统管理条例».Extra2

/- 原文
第二条　本条例所称的公共安全监控报警系统（以下简称监控报警系统），是指采用视频监控、探测器等技术设备，对本条例规定的涉及公共安全的场所和区域进行信息采集、传输、显示、报警、存储和管理的系统。
-/

/- 公共安全监控报警系统法定范围。对条例规定的涉及公共安全场所和区域开展信息管理和报警的系统受本条例规制 -/
def publicSafetySystemScope (designatedPublicSafetyVenueOrArea managesSafetyInformation providesAlarmFunction : Bool) : Bool :=
  designatedPublicSafetyVenueOrArea && managesSafetyInformation && providesAlarmFunction

theorem publicSafetySystemScopeBoundary :
    publicSafetySystemScope true true true = true ∧ publicSafetySystemScope true true false = false := by decide

example : publicSafetySystemScope true true true = true := by decide
example : publicSafetySystemScope true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市公共安全监控报警系统管理条例».Extra2

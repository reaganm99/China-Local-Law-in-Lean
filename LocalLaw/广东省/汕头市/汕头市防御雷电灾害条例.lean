import Std

/- 《汕头市防御雷电灾害条例》
汕头市人民代表大会常务委员会 · 索引公布日 2021-02-01，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例»

/- 原文
第十条　市、区（县）气象主管机构应当在城乡显著位置、交通枢纽、公共活动场所、户外旅游景点、重点工程所在地、应急避难场所以及雷电灾害易发区域设立明显的雷电防护警示标识，并结合实际设立雷电灾害预警传播设施或者利用现有的传播设施，及时准确传播雷电灾害预报预警信息。
-/

/- 气象主管机构警示标识和预警传播。在所列地点设明显警示标识，结合实际设立或利用传播设施，及时准确传播预报预警。 -/
def lightningWarningComplies (visibleSign newFacility reusedFacility timely accurate : Bool) : Bool :=
  visibleSign && (reusedFacility || newFacility) && timely && accurate

theorem lightningWarningCompliesRule (newFacility : Bool) : lightningWarningComplies true newFacility true true true = true := by
  rfl

example : lightningWarningComplies true false true true true = true := by decide
example : lightningWarningComplies true false true true false = false := by decide

/- 原文
第十三条　新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
新建、改建、扩建建设工程雷电防护装置的设计、施工，可以由取得相应建设、公路、水路、铁路、民航、水利、电力、核电、通信等专业工程设计、施工资质的单位承担。
-/

/- 雷电防护装置与主体工程同步。新建、改建、扩建项目的雷电防护装置应与主体工程同时设计、施工及投入使用。 -/
def lightningWorkSynchronized (designedTogether builtTogether commissionedTogether : Bool) : Bool :=
  designedTogether && builtTogether && commissionedTogether

theorem lightningWorkSynchronizedRule (builtTogether commissionedTogether : Bool) : lightningWorkSynchronized false builtTogether commissionedTogether = false := by
  rfl

example : lightningWorkSynchronized true true true = true := by decide
example : lightningWorkSynchronized true true false = false := by decide

/- 原文
第二十三条　市气象主管机构应当为在本市行政区域内从事雷电防护装置检测活动的机构建立信用档案；对出现失信行为的，依据国家有关规定向社会公布。
-/

/- 本市雷电防护装置检测机构信用档案。市气象主管机构应为在本市开展检测的机构建立档案，出现失信行为的按国家规定公开。 -/
def lightningCreditRecordComplies (localActivity lostCredit recordCreated disclosedUnderNationalRules : Bool) : Bool :=
  !localActivity || (recordCreated && (!lostCredit || disclosedUnderNationalRules))

theorem lightningCreditRecordCompliesRule  : lightningCreditRecordComplies true false false false = false := by
  decide

example : lightningCreditRecordComplies true true true true = true := by decide
example : lightningCreditRecordComplies true true true false = false := by decide

end LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例»


/- 《汕头市防御雷电灾害条例》
汕头市人民代表大会常务委员会 · 索引公布日 2021-02-01，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例».Extra12

/- 原文
第十二条　下列场所或者设施，应当安装符合国家有关防雷标准的雷电防护装置：
（一）国家《建筑物防雷设计规范》规定的一、二、三类防雷建筑物、构筑物；
（二）石油、化工、燃气等易燃易爆物资的生产、储运、输送、销售等场所和设施，煤炭、电力主要生产设施和输配电系统；
（三）邮电通信、广播电视、医疗卫生、金融证券、计算机信息系统等社会公共服务系统的主要设施；
（四）体育场馆、影剧院、商场、宾馆、医院、学校、车站、机场、露天的大型娱乐、游乐设施等公共服务设施和人员密集场所；
（五）农村雷电灾害风险等级较高的村民集中居住区和种养殖区；
（六）其他法律、法规规定应当安装雷电防护装置的场所或者设施。
-/

/- 第（一）、（三）至（六）项的安装义务。列举场所、设施须安装符合国家防雷标准的防护装置 -/
def requiresStandardProtection
    (classifiedStructure keyPublicServiceFacility publicOrCrowdedSite
      higherRiskRuralSettlementOrFarm otherLegalRequirement : Bool) : Bool :=
  classifiedStructure || keyPublicServiceFacility || publicOrCrowdedSite ||
    higherRiskRuralSettlementOrFarm || otherLegalRequirement

theorem higherRiskVillageRequiresInstallation (classified publicService crowded other : Bool) :
    requiresStandardProtection classified publicService crowded true other = true := by
  simp [requiresStandardProtection]

example : requiresStandardProtection false true false false false = true := rfl
example : requiresStandardProtection false false false false false = false := rfl

/- 原文
第十五条　房屋建筑工程和市政基础设施工程雷电防护装置的设计审核和竣工验收，纳入建筑工程施工图审查和竣工验收备案，由住房城乡建设部门依法进行监管。
房屋建筑工程和市政基础设施工程中含有油库、气库、弹药库、化学品仓库和烟花爆竹、民用爆炸物品、石化等易燃易爆附属工程的，其主体工程纳入建筑工程施工图审查和竣工验收备案管理，由住房城乡建设主管部门负责；其易燃易爆附属工程雷电防护装置的装置设计审核和竣工验收由气象主管机构负责。
公路、水路、铁路、民航、水利、电力、核电、通信等专业建设工程的主管部门，依法负责相应领域内建设工程的防雷管理。
-/

/- 防雷审核验收与监管的部门分工。房建或市政主体纳入施工图审查及竣工验收备案，由住建部门监管，特定附属工程由气象机构负责，专业工程由相应主管部门管理 -/
inductive LightningProject where
  | buildingOrMunicipalMain | specifiedAnnex | specialized

inductive LightningAuthority where
  | housingAndConstruction | meteorology | sector
  deriving DecidableEq

def lightningAuthority : LightningProject → LightningAuthority
  | .buildingOrMunicipalMain => .housingAndConstruction
  | .specifiedAnnex => .meteorology
  | .specialized => .sector

theorem annexGoesToMeteorology :
    lightningAuthority .specifiedAnnex = .meteorology := rfl

example : lightningAuthority .buildingOrMunicipalMain = .housingAndConstruction := rfl
example : lightningAuthority .specialized ≠ .meteorology := by decide

end LocalLaw.«广东省».«汕头市».«汕头市防御雷电灾害条例».Extra12

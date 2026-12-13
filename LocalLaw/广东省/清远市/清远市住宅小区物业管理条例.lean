import Std

/- 《清远市住宅小区物业管理条例》
清远市人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
-/

namespace LocalLaw.«广东省».«清远市».«清远市住宅小区物业管理条例»

/- 原文
第七条　市、县级人民政府有关行政管理部门按照各自职责，在住宅小区物业管理区域开展监督管理和行政执法工作：
（一）市场监督管理部门负责对物业服务收费进行监督检查，对物业管理区域电梯等特种设备安全进行监督管理，依法查处物业管理区域违法违规收费、广告内容违法等行为。
（二）城市管理综合执法部门负责依法查处物业管理区域损坏绿地、擅自损毁树木和园林、违法设置户外广告、违法饲养家畜家禽以及乱丢垃圾、乱涂乱画、乱张贴等行为。
（三）公安机关负责监督和指导物业服务人建立健全和落实公共秩序维护制度、岗位责任制度、秩序维护人员管理制度和紧急情况应急预案；做好物业管理区域流动人口和出租房屋的管理工作；依法查处物业管理区域违反社会生活噪音污染防治法律法规的行为；依法查处职权范围内的消防违法行为；依法打击物业管理服务中的欺行霸市行为；依法查处在物业管理区域违反治安管理的行为。
（四）消防救援机构依法对本行政区域内住宅小区物业服务人以及其他单位和个人履行消防安全职责的情况进行消防监督检查；依法查处职权范围内的消防违法行为；依法查处物业管理区域电动自行车、电动摩托车、电动三轮车违法停放、违法充电、违法进入电梯轿厢等行为。
（五）价格、城乡规划、生态环境、卫生健康、民政、农业农村、水利、应急管理、文化广电旅游体育等其他行政管理部门，依照相关法律法规，按照各自职责做好物业管理活动监督管理和行政执法工作。
-/

/- 第一项物业服务收费。市场监督管理部门在住宅小区物业管理区域监督检查物业服务收费。 -/
def marketFeeOversight (insideResidentialPropertyArea propertyServiceFee : Bool) : Bool :=
  insideResidentialPropertyArea && propertyServiceFee

theorem marketFeeOversightRule (propertyServiceFee : Bool) : marketFeeOversight true propertyServiceFee = propertyServiceFee := by
  rfl

example : marketFeeOversight true true = true := by decide
example : marketFeeOversight true false = false := by decide

/- 原文
第十四条　物业管理区域按照下列规定划分：
（一）同一个建筑区划内的地上、地下建筑物和设施设备、相关场地不可分割的，应当划分为一个物业管理区域；
（二）同一个建筑区划内被同一围墙围蔽成一个封闭区域的，应当划分为一个物业管理区域；
（三）同一个建筑区划内的地上、地下建筑物和设施设备、相关场地能够分割并独立使用，并且有市政道路、河道或者围墙等分割为两个以上自然街坊或者封闭小区的，可以分别划分为独立的物业管理区域；
（四）分期开发建设或者两个以上建设单位开发建设的物业，其配套设施设备和相关场地是共用或者被同一围墙围蔽成一个封闭区域的,应当划定为一个物业管理区域；其配套设施设备和相关场地能够分割并独立使用，并且有市政道路、河道或者围墙等分割为两个以上自然街坊或者封闭小区的，可以分别划分为独立的物业管理区域；
（五）不同物业管理区域地理上自然相连的，经各自的业主大会同意后，可以合并为一个物业管理区域。
-/

/- 第五项。物业管理区域自然相连且各自业主大会同意，可以合并。 -/
def mayMergeTwoAreas (adjacent firstConsent secondConsent : Bool) : Bool :=
  adjacent && firstConsent && secondConsent

theorem mayMergeTwoAreasRule (secondConsent : Bool) : mayMergeTwoAreas true true secondConsent = secondConsent := by
  rfl

example : mayMergeTwoAreas true true true = true := by decide
example : mayMergeTwoAreas true true false = false := by decide

/- 原文
第三十条　物业管理委员会成立后，可以持街道办事处或者乡镇人民政府出具的成立证明向公安机关申请刻制印章，并交由物业管理委员会负责人或者负责人指定的专人保管。印章的使用由物业管理委员会会议决定。
物业管理委员会解散后，印章由保管人交回街道办事处或者乡镇人民政府销毁。
-/

/- 第一款申请刻章。委员会成立后，可持街道办事处或乡镇人民政府出具的成立证明申请刻章。 -/
def mayRequestSeal (established officialFormationCertificate : Bool) : Bool :=
  established && officialFormationCertificate

theorem mayRequestSealRule (officialFormationCertificate : Bool) : mayRequestSeal true officialFormationCertificate = officialFormationCertificate := by
  rfl

example : mayRequestSeal true true = true := by decide
example : mayRequestSeal true false = false := by decide

/- 原文
第三十八条　住宅小区物业管理区域的电梯、消防设施等涉及人身、财产安全的设施设备，应当委托具有相应资质的专业性服务企业进行维修、养护、申报检验。物业服务人应当与电梯、消防等设施设备维修保养单位，在委托维修保养合同中明确安全责任条款。
-/

/- 第一句维修、养护和申报检验委托。涉及人身财产安全的设施设备，其维修、养护和申报检验应委托具相应资质的专业企业。 -/
def qualifiedContractor (professionalEnterprise relevantQualifications : Bool) : Bool :=
  professionalEnterprise && relevantQualifications

theorem qualifiedContractorRule (relevantQualifications : Bool) : qualifiedContractor true relevantQualifications = relevantQualifications := by
  rfl

example : qualifiedContractor true true = true := by decide
example : qualifiedContractor true false = false := by decide

/- 原文
第五十三条　发生下列危及房屋使用和人身财产安全的紧急情况，需要立即对住宅物业共用部位、共用设施设备进行维修、更新、改造的，业主委员会可以向有关部门申请使用物业专项维修资金；经业主委员会同意，物业服务人可以直接申请使用物业专项维修资金；没有业主委员会的，经居民委员会或者村民委员会同意，物业服务人可以直接申请使用物业专项维修资金；没有业主委员会、物业服务人的，可以由居民委员会或者村民委员会提出申请，街道办事处、乡镇人民政府组织代修，代修费用从物业专项维修资金账户中列支：
（一）电梯故障；
（二）消防设施故障；
（三）屋面、外墙渗漏；
（四）楼体外立面存在脱落危险；
（五）未移交供水公司的二次供水水泵损坏或者水管爆裂导致供水中断；
（六）排水设施坍塌、堵塞、爆裂导致无法正常排水；
（七）其他危及房屋使用和人身财产安全的紧急情况。
-/

/- 物业服务人直接申请。发生符合条文的共有部位或设施紧急维修更新改造需求时，由业委会同意；无业委会则由居委会或村委会同意。 -/
def providerMayApply (urgentWork hasOwnerCommittee ownerConsent residentOrVillageConsent : Bool) : Bool :=
  urgentWork && (if hasOwnerCommittee then ownerConsent else residentOrVillageConsent)

theorem providerMayApplyRule (ownerConsent consent : Bool) : providerMayApply true false ownerConsent consent = consent := by
  rfl

example : providerMayApply true false false true = true := by decide
example : providerMayApply true true false true = false := by decide

/- 原文
第六十六条　违反本条例第五十七条第四款规定，单位、组织或者个人擅自挪用、侵占公共收益的，由县级以上地方人民政府房地产行政主管部门追回挪用、侵占的公共收益，给予警告，没收违法所得，可以并处挪用、侵占数额两倍以下罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。
-/

/- 行政罚款倍数上限。擅自挪用或侵占公共收益，可以并处涉案数额两倍以下罚款。 -/
def withinRevenueFineCap (taken fine : Nat) : Prop :=
  fine ≤ 2 * taken

theorem fineAtCap (taken : Nat) : withinRevenueFineCap taken (2 * taken) :=
  Nat.le_refl _

example : withinRevenueFineCap 300 600 := by unfold withinRevenueFineCap; decide
example : ¬ withinRevenueFineCap 300 601 := by unfold withinRevenueFineCap; decide

end LocalLaw.«广东省».«清远市».«清远市住宅小区物业管理条例»

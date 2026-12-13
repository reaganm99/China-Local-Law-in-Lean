import Std

/- 《安阳市小型生产经营场所消防安全管理条例》
安阳市人民代表大会常务委员会 · 索引公布日 2024-06-25，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市小型生产经营场所消防安全管理条例»

/- 原文
第二条　本市行政区域内小型生产经营场所的消防安全管理活动适用本条例。
本条例所称小型生产经营场所是指消防安全重点单位以外的下列营利性和非营利性场所：
（一）员工人数不足一百人且建筑面积不足三千平方米的非易燃易爆物生产加工场所；
（二）建筑面积不足五千平方米的存储型物流场所；
（三）住宿床位不足一百张的寄宿制学校和住宿床位不足五十张的托儿所、幼儿园；
（四）校外培训机构、午托班、自习室；
（五）床位不足五十张的医疗、养老、福利机构和孕婴服务场所；
（六）建筑面积不足一千平方米的商店、超市、市场；
（七）餐位数不足一百人的餐饮场所；
（八）客房数不足五十间的宾馆、旅馆以及其他住宿服务场所；
（九）建筑面积不足二百平方米的歌舞娱乐、演出放映、游艺游乐、网吧，不足五百平方米的健身休闲、剧本娱乐等场所；
（十）其他与上述规模相当、性质相近的场所。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 商店、超市及市场的适用范围。本市非消防安全重点单位的商店、超市及市场，建筑面积不足一千平方米的纳入。 -/
def retailPremisesCovered (inCity keyUnit : Bool) (area : Nat) : Bool :=
  inCity && !keyUnit && decide (area < 1000)

theorem retailPremisesCoveredBoundary (area : Nat) : retailPremisesCovered true false area = decide (area < 1000) := by
  simp [retailPremisesCovered]

example : retailPremisesCovered true false 999 = true := by decide
example : retailPremisesCovered true false 1000 = false := by decide

/- 原文
第五条　各开发区、示范区管理机构应当根据市、县（市）、区人民政府的授权，做好管理区域的消防工作。
-/

/- 开发区、示范区管理机构职责。管理机构按照市、县（市）、区人民政府的授权负责管理区域内相关工作。 -/
def zoneDutyApplies (governmentAuthorization withinZone : Bool) : Bool :=
  governmentAuthorization && withinZone

theorem zoneDutyAppliesBoundary (withinZone : Bool) : zoneDutyApplies true withinZone = withinZone := by
  simp [zoneDutyApplies]

example : zoneDutyApplies true true = true := by decide
example : zoneDutyApplies false true = false := by decide

/- 原文
第六条　市、县（市）、区人民政府应急管理部门对本行政区域内小型生产经营场所的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
市、县（市）、区消防救援机构依法履行小型生产经营场所消防安全监督管理职能，开展消防救援、消防监督检查和火灾事故调查处理等相关工作。
市、县（市）、区人民政府住房城乡建设部门按照职责负责小型生产经营场所建设工程的消防设计审查、消防验收、备案、抽查，并开展监督检查。
公安派出所按照法律、法规规定，对小型生产经营场所开展日常消防监督检查和消防安全宣传教育。
市、县（市）、区人民政府有关部门应当坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内依法做好本行业、本领域的消防安全工作，有针对性地开展消防安全检查，及时督促有关单位落实消防安全职责、整改火灾隐患。
新兴行业、领域的小型生产经营场所消防安全监督管理职责不明确的，由市、县（市）、区人民政府按照业务相近的原则确定行业监督管理部门。
-/

/- 新兴行业的监管部门确定。新兴行业的监管职责不明确时，相应政府按照业务相近原则确定部门。 -/
def mustDesignateRegulator (emergingSector dutyUnclear : Bool) : Bool :=
  emergingSector && dutyUnclear

theorem mustDesignateRegulatorBoundary (dutyUnclear : Bool) : mustDesignateRegulator true dutyUnclear = dutyUnclear := by
  simp [mustDesignateRegulator]

example : mustDesignateRegulator true true = true := by decide
example : mustDesignateRegulator true false = false := by decide

/- 原文
第十六条　小型生产经营场所应当按照标准配置灭火器、应急照明、缓降逃生绳、破窗安全锤等消防设施器材，设置疏散示意图等消防安全标志，定期组织检验、维修，确保完好有效。
歌舞娱乐场所应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散。
-/

/- 定期检验维修义务。小型生产经营场所应当定期组织消防设施器材检验和维修。 -/
def periodicUpkeepComplete (periodicInspection periodicMaintenance : Bool) : Bool :=
  periodicInspection && periodicMaintenance

theorem periodicUpkeepCompleteBoundary (periodicMaintenance : Bool) : periodicUpkeepComplete true periodicMaintenance = periodicMaintenance := by
  simp [periodicUpkeepComplete]

example : periodicUpkeepComplete true true = true := by decide
example : periodicUpkeepComplete true false = false := by decide

/- 原文
第十七条　小型生产经营场所用火应当遵守下列规定：
（一）禁止在具有火灾、爆炸危险的场所吸烟、使用明火。因施工等特殊情况需要使用明火作业的，事先按照规定办理本单位内部的审批手续，作业人员遵守安全规定，并采取严密的消防安全措施；
（二）进行电焊、气焊等明火作业前，清除动火施工区域易燃可燃物，配置灭火器材，专人监护，在确认无火灾、爆炸危险后方可动火施工，作业人员必须持证上岗，并遵守消防安全操作规程；
（三）禁止人员密集的小型生产经营场所在营业、使用期间进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工、维修作业；
（四）人员密集的小型生产经营场所或者两个以上小型生产经营场所共同使用的建筑物局部施工需要使用明火时，施工单位和使用单位应当共同采取措施，将动火施工区域与使用、营业区域进行防火分隔，保证施工及使用范围的消防安全；
（五）炉火、烟道等设施与可燃物之间采取防火隔热措施；
（六）其他用火消防安全管理规定。
-/

/- 单位内部审批。具有火灾、爆炸危险的场所因特殊需要使用明火作业，负有事先办理本单位内部审批的义务。 -/
def priorApprovalRequired (hazardousSite specialNeedForOpenFlame : Bool) : Bool :=
  hazardousSite && specialNeedForOpenFlame

theorem priorApprovalRequiredBoundary (hazardousSite : Bool) : priorApprovalRequired hazardousSite true = hazardousSite := by
  simp [priorApprovalRequired]

example : priorApprovalRequired true true = true := by decide
example : priorApprovalRequired false true = false := by decide

/- 原文
第二十条　禁止在下列建筑、场所内设置住宿与生产、储存、经营合用的小型生产经营场所：
（一）生产、储存、经营易燃易爆危险品的建筑；
（二）具有火灾危险的厂房、仓库、集贸市场、商场和公共娱乐场所；
（三）地下建筑；
（四）法律、法规、消防技术规范规定的其他建筑和场所。
-/

/- 地下建筑的场所设置限制。地下建筑内禁止设置住宿与生产、储存、经营合用的小型生产经营场所。 -/
def undergroundMixedUseProhibited (underground mixedLodging smallPremises : Bool) : Bool :=
  underground && mixedLodging && smallPremises

theorem undergroundMixedUseProhibitedBoundary (mixedLodging : Bool) : undergroundMixedUseProhibited true mixedLodging true = mixedLodging := by
  simp [undergroundMixedUseProhibited]

example : undergroundMixedUseProhibited true true true = true := by decide
example : undergroundMixedUseProhibited true false true = false := by decide

/- 原文
第二十一条　本条例第二十条规定以外的小型生产经营场所确需留人值守并住宿的，应当符合下列消防技术标准：
（一）住宿部分设置在靠近门窗、便于逃生的位置，并与生产、储存、经营部分之间设置符合相关技术标准的防火分隔；
（二）配备独立式火灾探测报警器或者火灾自动报警系统、自动喷水灭火设施或者自动喷水局部应用设施、应急照明灯具等消防器材、设施设备，并保持完好有效；
（三）疏散通道和安全出口的宽度满足人员安全疏散的需要并保持畅通；
（四）其他消防安全管理规定。
-/

/- 值守住宿标准的适用范围。不属第二十条禁止范围的小型生产经营场所，确需留人值守并住宿时适用本条标准。 -/
def overnightStandardsApply (smallPremises article20Prohibited overnightDutyNecessary : Bool) : Bool :=
  smallPremises && !article20Prohibited && overnightDutyNecessary

theorem overnightStandardsApplyBoundary (overnightDutyNecessary : Bool) : overnightStandardsApply true false overnightDutyNecessary = overnightDutyNecessary := by
  simp [overnightStandardsApply]

example : overnightStandardsApply true false true = true := by decide
example : overnightStandardsApply true true true = false := by decide

/- 原文
第二十八条　违反本条例第十八条第五项规定的，由消防救援机构、公安派出所或者乡镇人民政府、街道办事处按照各自职权责令改正；拒不改正的，处二百元罚款。
-/

/- 责令改正后拒不改正的罚款。违反第十八条第五项，经有权机关责令改正后拒不改正的，处二百元罚款。 -/
def correctionFine (breach ordered refused : Bool) : Option Nat :=
  if breach && ordered && refused then some 200 else none

theorem correctionFineBoundary (refused : Bool) :
    correctionFine true true refused = (if refused then some 200 else none) := by
  cases refused <;> rfl

example : correctionFine true true true = some 200 := by decide
example : correctionFine true false true = none := by decide

end LocalLaw.«河南省».«安阳市».«安阳市小型生产经营场所消防安全管理条例»

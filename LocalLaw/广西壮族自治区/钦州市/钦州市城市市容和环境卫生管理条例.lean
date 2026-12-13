import Std

/- 《钦州市城市市容和环境卫生管理条例》
钦州市人民代表大会常务委员会 · 索引公布日 2019-04-09，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。
-/

/- 管理基本原则。城市市容和环境卫生工作兼顾统一领导、属地负责、专业管理、公众参与。 -/
def publicParticipationRequiredRule (unified localDuty specialist publicParticipation : Bool) : Bool :=
  unified && localDuty && specialist && publicParticipation

theorem publicParticipationRequired : publicParticipationRequiredRule true true true false = false := by
  decide

example : publicParticipationRequiredRule true true true true = true := by decide
example : publicParticipationRequiredRule true true true false = false := by decide

/- 原文
第十一条　禁止在城市建（构）筑物、地面或者杆柱、线缆、护栏、路牌、变压器等设施上刻画、涂写以及擅自张挂、张贴宣传品等。
-/

/- 刻画涂写和宣传品。禁止在所列城市表面刻画、涂写以及擅自张挂、张贴宣传品。 -/
def authorizedPostingOutsideBanRule (urbanSurface carving writing hanging posting authorization : Bool) : Bool :=
  urbanSurface && (carving || writing || ((hanging || posting) && !authorization))

theorem authorizedPostingOutsideBan : authorizedPostingOutsideBanRule true false false false true true = false := by
  decide

example : authorizedPostingOutsideBanRule true false false false true false = true := by decide
example : authorizedPostingOutsideBanRule true false false false true true = false := by decide

/- 原文
第十四条　设在城市道路和其他公共场所上的各类管、线、杆、箱、亭、体育健身器械、城市雕塑等设施，出现缺损、废弃的，所有权人或者管理人应当及时清理、修复或者更换。
任何单位和个人不得在前款规定的设施上晾晒、吊挂物品。
-/

/- 公共设施及时处理。公共场所设施缺损或废弃时所有权人或管理人应及时清理、修复或更换。 -/
def damagedFacilityRequiresTimelyActionRule (publicFacility owner manager damaged abandoned timely cleaned repaired replaced : Bool) : Bool :=
  !(publicFacility && (owner || manager) && (damaged || abandoned)) || (timely && (cleaned || repaired || replaced))

theorem damagedFacilityRequiresTimelyAction : damagedFacilityRequiresTimelyActionRule true true false true false false false true false = false := by
  decide

example : damagedFacilityRequiresTimelyActionRule true false true true false true false true false = true := by decide
example : damagedFacilityRequiresTimelyActionRule true true false true false false false true false = false := by decide

/- 原文
第十九条　道路照明设施的所有权人或者经营管理者应当加强照明设施的日常维护管理，确保使用安全、整洁美观，出现故障或者残缺的，应当及时修复或者更换。
-/

/- 道路照明故障或残缺。所有权人或经营管理者须及时修复或更换故障或残缺的道路照明设施。 -/
def lateLightingRepairFailsRule (lighting owner operator fault incomplete timely repair replacement : Bool) : Bool :=
  !(lighting && (owner || operator) && (fault || incomplete)) || (timely && (repair || replacement))

theorem lateLightingRepairFails : lateLightingRepairFailsRule true false true true false false true false = false := by
  decide

example : lateLightingRepairFailsRule true true false false true true false true = true := by decide
example : lateLightingRepairFailsRule true false true true false false true false = false := by decide

/- 原文
第二十五条　市容和环境卫生行政主管部门或者环境卫生专业单位应当安排环境卫生作业人员定时清运垃圾、及时清洗消毒垃圾容器，做到每日清理垃圾，逐步做到垃圾的无害化处理和综合利用。
-/

/- 垃圾清运及容器保洁。主管部门或专业单位应安排定时清运、每日清理和及时清洗消毒垃圾容器。 -/
def dailyCollectionAloneInsufficientRule (department professional collection daily wash disinfect : Bool) : Bool :=
  !(department || professional) || (collection && daily && wash && disinfect)

theorem dailyCollectionAloneInsufficient : dailyCollectionAloneInsufficientRule true false true true false false = false := by
  decide

example : dailyCollectionAloneInsufficientRule true false true true true true = true := by decide
example : dailyCollectionAloneInsufficientRule true false true true false false = false := by decide

/- 原文
第三十二条　住宅小区物业服务企业有权制止小区公共区域内的下列行为：
（一）乱扔垃圾、乱排污水；
（二）乱张贴、乱刻画、乱涂写、乱悬挂、乱堆放、乱搭盖；
（三）损坏公共照明、绿地等共用配套设施；
（四）随意停放车辆，妨碍消防通道和道路畅通；
（五）擅自摆摊设点。
-/

/- 物业服务企业制止权。住宅物业可制止小区公共区域所列行为，随意停车项须妨碍消防通道和道路畅通。 -/
def arbitraryParkingWithoutObstructionInsufficientRule (propertyCompany sharedArea dumping defacing damage arbitraryParking obstructs unauthorizedStall : Bool) : Bool :=
  propertyCompany && sharedArea && (dumping || defacing || damage || (arbitraryParking && obstructs) || unauthorizedStall)

theorem arbitraryParkingWithoutObstructionInsufficient : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true false false = false := by
  decide

example : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true true false = true := by decide
example : arbitraryParkingWithoutObstructionInsufficientRule true true false false false true false false = false := by decide

/- 原文
第五十八条　第三卫生间是指为方便异性人士陪同不能自理的亲属使用厕所而设立的卫生间。
-/

/- 第三卫生间的设立目的。第三卫生间供异性人士陪同不能自理的亲属使用。 -/
def thirdRestroomRequiresAssistancePurposeRule (restroom oppositeSex relative cannotSelfCare intendedForAccompaniment : Bool) : Bool :=
  restroom && oppositeSex && relative && cannotSelfCare && intendedForAccompaniment

theorem thirdRestroomRequiresAssistancePurpose : thirdRestroomRequiresAssistancePurposeRule true true true false true = false := by
  decide

example : thirdRestroomRequiresAssistancePurposeRule true true true true true = true := by decide
example : thirdRestroomRequiresAssistancePurposeRule true true true false true = false := by decide

/- 原文
第六十一条　本条例自2019年7月1日起施行。
- 8 -
- 7 -
-/

/- 实施日期。以年月日编码的日期比较，判断条例是否已施行。 -/
def dayBeforeCommencementInactiveRule (date : Nat) : Bool :=
  decide (20190701 ≤ date)

theorem dayBeforeCommencementInactive : dayBeforeCommencementInactiveRule 20190630 = false := by
  decide

example : dayBeforeCommencementInactiveRule 20190701 = true := by decide
example : dayBeforeCommencementInactiveRule 20190630 = false := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市城市市容和环境卫生管理条例»

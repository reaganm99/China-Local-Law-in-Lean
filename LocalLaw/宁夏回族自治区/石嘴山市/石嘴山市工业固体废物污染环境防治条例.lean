import Std

/- 《石嘴山市工业固体废物污染环境防治条例》
石嘴山市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f9f88326a1
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业固体废物污染环境防治条例»

/- 原文
第二条　本条例适用于本市行政区域内工业固体废物污染环境的防治及其监督管理。
放射性工业固体废物、工业危险废物污染环境的防治不适用本条例。
法律、法规对工业固体废物污染环境的防治另有规定的，从其规定。
-/

/- 适用及例外。本市工业固体废物污染防治及监督管理适用条例，排除所列两类废物及另有法律法规规定的情形。 -/
def industrialWasteScopeRule (inCity covered excluded superseded : Bool) : Bool := inCity && covered && !excluded && !superseded
theorem industrialWasteScope (l c e : Bool) : industrialWasteScopeRule l c e true = false := by simp [industrialWasteScopeRule]
example : industrialWasteScopeRule true true false false = true := by decide
example : industrialWasteScopeRule true true true false = false := by decide

/- 原文
第五条　产生、收集、贮存、运输、利用、处置工业固体废物的单位和个人，应当采取措施防止或者减少工业固体废物对环境的污染，对所造成的环境污染和生态损害依法承担责任。
-/

/- 污染和生态损害责任。有关单位和个人对造成的环境污染或生态损害依法承担责任。 -/
def wasteLiabilityRule (coveredActor pollution ecologicalDamage : Bool) : Bool := coveredActor && (pollution || ecologicalDamage)
theorem wasteLiability : wasteLiabilityRule true false true = true := by simp [wasteLiabilityRule]
example : wasteLiabilityRule true true false = true := by decide
example : wasteLiabilityRule true false false = false := by decide

/- 原文
第十八条　产生、收集、贮存、运输、利用、处置工业固体废物的单位应当将工业固体废物突发环境事件的防范措施纳入应急预案，开展应急演练，提升应急处置能力。
-/

/- 应急预案及演练义务。所列单位应将突发环境事件防范措施纳入预案并开展演练。 -/
def wasteEmergencyPlanRule (preventionInPlan drillsHeld : Bool) : Bool := preventionInPlan && drillsHeld
theorem wasteEmergencyPlan (p : Bool) : wasteEmergencyPlanRule p false = false := by simp [wasteEmergencyPlanRule]
example : wasteEmergencyPlanRule true true = true := by decide
example : wasteEmergencyPlanRule true false = false := by decide

/- 原文
第三十二条　在工业固体废物污染防治监督管理中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 监督管理人员处分。在监督管理中滥用职权、玩忽职守或徇私舞弊，依法给予处分。 -/
def wasteOfficialDisciplineRule (abuse negligence favoritism : Bool) : Bool := abuse || negligence || favoritism
theorem wasteOfficialDiscipline : wasteOfficialDisciplineRule false true false = true := by simp [wasteOfficialDisciplineRule]
example : wasteOfficialDisciplineRule true false false = true := by decide
example : wasteOfficialDisciplineRule false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«石嘴山市工业固体废物污染环境防治条例»

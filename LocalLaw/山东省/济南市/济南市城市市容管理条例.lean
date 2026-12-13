import Std

/- 《济南市城市市容管理条例》
济南市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
-/

namespace LocalLaw.«山东省».«济南市».«济南市城市市容管理条例»

/- 原文
第三条　本市城市市容管理工作实行统一领导、分级负责、公众参与、社会监督的原则。
-/

/- 管理原则。管理工作实行统一领导、分级负责、公众参与和社会监督。 -/
def coversPrinciples (unified tiered participation oversight : Bool) : Bool :=
  unified && tiered && participation && oversight
theorem publicOversightRequired : coversPrinciples true true true false = false := by decide
example : coversPrinciples true true true true = true := by decide
example : coversPrinciples true false true true = false := by decide

/- 原文
第六条　任何单位和个人都有享受良好城市市容的权利，同时负有维护城市市容的义务；对违反城市市容管理规定的行为有权进行劝阻和举报。
-/

/- 劝阻及举报权。单位及个人可对违反市容管理规定的行为劝阻及举报。 -/
inductive AppearanceAction where
  | discourage | report
def hasAppearanceRight (violation : Bool) : AppearanceAction → Bool
  | .discourage | .report => violation
theorem violationMayBeReported : hasAppearanceRight true .report = true := by decide
example : hasAppearanceRight true .discourage = true := by decide
example : hasAppearanceRight false .report = false := by decide

/- 原文
第十一条　城市市容维护责任人应当按照本条例规定和城市容貌标准做好城市市容维护工作，对在责任范围内发生的损害城市市容的行为，应当予以劝阻、制止，并可以要求城市管理部门依法处理。
-/

/- 责任范围内的行为。责任人应劝阻并制止责任范围内损害市容的行为。 -/
def mustDiscourageAndStop (withinArea damagesAppearance : Bool) : Bool :=
  withinArea && damagesAppearance
theorem dutyForDamageInArea : mustDiscourageAndStop true true = true := by decide
example : mustDiscourageAndStop true true = true := by decide
example : mustDiscourageAndStop false true = false := by decide

/- 原文
第十九条　封闭临街建筑物阳台、平台、外走廊的，不得超出原建筑设计外沿，外形、规格、色彩等应当符合城市容貌标准。
-/

/- 临街建筑封闭条件。封闭工程不得超出原设计外沿且应符合城市容貌标准。 -/
def enclosureConforms (beyondOriginalEdge meetsAppearanceStandard : Bool) : Bool :=
  !beyondOriginalEdge && meetsAppearanceStandard
theorem originalEdgeRequired : enclosureConforms true true = false := by decide
example : enclosureConforms false true = true := by decide
example : enclosureConforms false false = false := by decide

/- 原文
第三十九条　景观照明用电免交用电增容费，其运行电费按照居民生活用电价格计收。
-/

/- 景观照明价格。景观照明免增容费，运行电费按居民生活用电价格计收。 -/
def landscapeBillingConforms (capacityFeeCharged residentialRate : Bool) : Bool :=
  !capacityFeeCharged && residentialRate
theorem landscapeLightingResidentialRate : landscapeBillingConforms false false = false := by decide
example : landscapeBillingConforms false true = true := by decide
example : landscapeBillingConforms true true = false := by decide

/- 原文
第五十四条　鼓励单位和个人开展城市市容维护志愿服务活动，或者为志愿服务活动提供人员、技术、资金支持。
-/

/- 志愿服务鼓励方式。鼓励直接开展服务或提供人员、技术、资金支持。 -/
def isEncouraged (service personnel technical funding : Bool) : Bool :=
  service || personnel || technical || funding
theorem technicalSupportEncouraged : isEncouraged false false true false = true := by decide
example : isEncouraged true false false false = true := by decide
example : isEncouraged false false false false = false := by decide

/- 原文
第六十二条　凡不符合城市容貌标准的建（构）筑物或者设施，由市城市管理主管部门会同市自然资源和规划主管部门责令有关单位和个人限期改造或者拆除；逾期未改造或者拆除的依法予以处理。
-/

/- 逾期处理。不符合标准的建构筑物或设施，在所责令期限届满仍未改造或拆除时依法处理。 -/
def triggersFollowUp (nonconforming deadlinePassed remodeled removed : Bool) : Bool :=
  nonconforming && deadlinePassed && !remodeled && !removed
theorem overdueUncorrectedTriggersHandling : triggersFollowUp true true false false = true := by decide
example : triggersFollowUp true true false false = true := by decide
example : triggersFollowUp true true true false = false := by decide

/- 原文
第六十五条　县参照本条例执行。
-/

/- 县参照执行。条例对县规定参照执行。 -/
inductive JurisdictionKind where
  | county | urbanDistrict
def appliesByArticle65Reference : JurisdictionKind → Bool
  | .county => true
  | .urbanDistrict => false
theorem countyCoveredByReference : appliesByArticle65Reference .county = true := by decide
example : appliesByArticle65Reference .county = true := by decide
example : appliesByArticle65Reference .urbanDistrict = false := by decide

end LocalLaw.«山东省».«济南市».«济南市城市市容管理条例»

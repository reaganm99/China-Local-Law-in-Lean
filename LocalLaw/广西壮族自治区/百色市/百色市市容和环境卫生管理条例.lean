import Std

/- 《百色市市容和环境卫生管理条例》
百色市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2025-12-09
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市市容和环境卫生管理条例»

/- 原文
第三条　市容和环境卫生管理工作坚持以人为本、属地管理、科学高效、公众参与的原则。
-/

/- 市容和环境卫生管理原则。坚持以人为本、属地管理、科学高效、公众参与。 -/
def sanitationPrinciplesRule (peopleCentered territorialManagement scientificEfficient publicParticipation : Bool) : Bool := peopleCentered && territorialManagement && scientificEfficient && publicParticipation

theorem sanitationPrinciples (peopleCentered territorialManagement scientificEfficient publicParticipation : Bool) (h : sanitationPrinciplesRule peopleCentered territorialManagement scientificEfficient publicParticipation = true) : publicParticipation = true := by
  cases publicParticipation <;> simp_all [sanitationPrinciplesRule]

example : sanitationPrinciplesRule true true true true = true := by decide
example : sanitationPrinciplesRule true true true false = false := by decide

/- 原文
第六条　提倡和鼓励居民委员会、住宅小区业主大会依法制定维护市容和环境卫生的公约，协助、组织、动员、指导社区内单位和居民积极参加市容和环境卫生管理活动，对社区内违反市容和环境卫生管理规定的行为进行监督、劝阻、举报。
-/

/- 社区公约的政策倡导。提倡和鼓励居民委员会或住宅小区业主大会依法制定维护市容和环境卫生公约。 -/
def communitySanitationCompactRule (residentsCommittee ownersAssembly lawfulCompact : Bool) : Bool := (residentsCommittee || ownersAssembly) && lawfulCompact

theorem communitySanitationCompact (residentsCommittee ownersAssembly lawfulCompact : Bool) (h : ownersAssembly = true) : communitySanitationCompactRule residentsCommittee ownersAssembly lawfulCompact = lawfulCompact := by
  simp [communitySanitationCompactRule, h]

example : communitySanitationCompactRule false true true = true := by decide
example : communitySanitationCompactRule true false false = false := by decide

/- 原文
第十一条　城市照明设施的所有权人或者管理者，应当保持照明设施完好，出现破损、污损或者其他影响市容情形的，应当及时修复、清洁或者更换。
-/

/- 照明设施损污处置。照明设施破损、污损或出现其他影响市容情形时，所有权人或管理者须及时修复、清洁或者更换。 -/
def lightingResponseRule (affectsAppearance timelyRepair timelyCleaning timelyReplacement : Bool) : Bool := !affectsAppearance || timelyRepair || timelyCleaning || timelyReplacement

theorem lightingResponse (affectsAppearance timelyRepair timelyCleaning timelyReplacement : Bool) (h : timelyReplacement = true) : lightingResponseRule affectsAppearance timelyRepair timelyCleaning timelyReplacement = true := by
  simp [lightingResponseRule, h]

example : lightingResponseRule true false false true = true := by decide
example : lightingResponseRule true false false false = false := by decide

/- 原文
第二十四条　建设工程施工场地与市政道路连接的道路应当硬化，场内应当设置集水池、沉淀池、排水沟，出口处应当设置冲洗平台冲洗车辆。
-/

/- 施工场地道路与排水、冲洗设施。连接市政道路的道路应硬化，场内设置集水池、沉淀池及排水沟，出口应设冲洗平台冲洗车辆。 -/
def constructionSiteDrainageRule (connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit : Bool) : Bool := connectorPaved && collectionPool && sedimentationPool && drainageDitch && exitWashPlatform && vehiclesWashedAtExit

theorem constructionSiteDrainage (connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit : Bool) (h : constructionSiteDrainageRule connectorPaved collectionPool sedimentationPool drainageDitch exitWashPlatform vehiclesWashedAtExit = true) : vehiclesWashedAtExit = true := by
  cases vehiclesWashedAtExit <;> simp_all [constructionSiteDrainageRule]

example : constructionSiteDrainageRule true true true true true true = true := by decide
example : constructionSiteDrainageRule true true true true true false = false := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市市容和环境卫生管理条例»

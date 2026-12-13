import Std

/- 《开封市河湖保护管理条例》
开封市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
-/

namespace LocalLaw.«河南省».«开封市».«开封市河湖保护管理条例»

/- 原文
第二条　本条例适用于本市行政区域内的河流、湖泊、水库、人工水道等工程设施及其水体（以下统称河湖）的保护与管理。
本市行政区域内城市饮用水水源地的黑池、柳池等河湖的保护与管理按照有关法律法规执行，不适用本条例。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 适用范围。核对本市河湖保护管理且不属于所列饮用水水源地排除情形。 -/
def riverLakeScopeRule (localRiverLakeManagement outsideSourceException : Bool) : Bool := localRiverLakeManagement && outsideSourceException
theorem riverLakeScope (outsideSourceException : Bool) (h : riverLakeScopeRule false outsideSourceException = true) : False := by
  simp [riverLakeScopeRule] at h
example : riverLakeScopeRule true true = true := by decide
example : riverLakeScopeRule true false = false := by decide

/- 原文
第十二条　河湖保护与管理规划应当包括河湖现状分析，防洪、排涝、水资源配置要求，水功能区划以及水质保护目标，岸线空间管控与利用，允许或者限制、禁止开发利用的活动，河湖治理具体措施等内容。
-/

/- 规划内容。核对规划对水功能区划和水质保护目标的规定。 -/
def waterPlanningContentsRule (functionalZoning qualityTargets : Bool) : Bool := functionalZoning && qualityTargets
theorem waterPlanningContents (qualityTargets : Bool) (h : waterPlanningContentsRule false qualityTargets = true) : False := by
  simp [waterPlanningContentsRule] at h
example : waterPlanningContentsRule true true = true := by decide
example : waterPlanningContentsRule true false = false := by decide

/- 原文
第二十三条　在河湖管理范围内进行下列活动的，必须报经有管辖权的水行政主管部门批准；涉及其他部门的，按照有关规定执行：
（一）采砂、取土、淘金、弃置砂石或者淤泥；
（二）爆破、钻探、挖筑鱼塘；
（三）在河湖滩地存放物料、修建厂房或者其他建筑设施；
（四）在河湖滩地开采地下资源及进行考古发掘。
-/

/- 河湖滩地考古发掘。在河湖管理范围内的滩地开展考古发掘，应报有管辖权的水行政主管部门批准。 -/
def archaeologyApprovalRule (archaeologyOnManagedFloodplain competentWaterApproval : Bool) : Bool := !archaeologyOnManagedFloodplain || competentWaterApproval
theorem archaeologyApproval (competentWaterApproval : Bool) (h : archaeologyApprovalRule true competentWaterApproval = true) : competentWaterApproval = true := by
  simpa [archaeologyApprovalRule] using h
example : archaeologyApprovalRule false false = true := by decide
example : archaeologyApprovalRule true false = false := by decide

/- 原文
第二十七条　在堤防安全保护区内，禁止取土、挖坑、打井、建窑、葬坟、钻探、爆破、挖筑鱼塘、开渠等危害堤防安全的活动。
-/

/- 堤防安全保护区。保护区内禁止葬坟。 -/
def burialRestrictionRule (inProtectionZone burial : Bool) : Bool := !(inProtectionZone && burial)
theorem burialRestriction (burial : Bool) (h : burialRestrictionRule true burial = true) : burial = false := by
  simpa [burialRestrictionRule] using h
example : burialRestrictionRule false true = true := by decide
example : burialRestrictionRule true true = false := by decide

/- 原文
第三十六条　市、县（区）水行政主管部门应当依法划定并公布禁止游泳、垂钓的河湖水域和时段，并设置警示标志。在禁止的水域和时段内不得游泳、垂钓。
在允许游泳、垂钓水域和时段，游泳、垂钓人员和组织者应当采取必要的安全防护措施。
-/

/- 市县水行政主管部门公布程序。禁止游泳、垂钓的河湖水域和时段应依法划定并公布。 -/
def announceRestrictedWatersRule (areasAndPeriodsDesignated areasAndPeriodsPublished : Bool) : Bool := areasAndPeriodsDesignated && areasAndPeriodsPublished
theorem announceRestrictedWaters (areasAndPeriodsPublished : Bool) (h : announceRestrictedWatersRule false areasAndPeriodsPublished = true) : False := by
  simp [announceRestrictedWatersRule] at h
example : announceRestrictedWatersRule true true = true := by decide
example : announceRestrictedWatersRule true false = false := by decide

/- 原文
第三十七条　在河湖管理范围内，禁止炸鱼、毒鱼、电鱼、违规网鱼以及未经许可开展水上经营等污染河湖、破坏水生态的活动。
-/

/- 水上经营许可。在河湖管理范围内开展水上经营应取得许可。 -/
def waterBusinessPermissionRule (businessInManagedArea licensed : Bool) : Bool := !businessInManagedArea || licensed
theorem waterBusinessPermission (licensed : Bool) (h : waterBusinessPermissionRule true licensed = true) : licensed = true := by
  simpa [waterBusinessPermissionRule] using h
example : waterBusinessPermissionRule false false = true := by decide
example : waterBusinessPermissionRule true false = false := by decide

/- 原文
第四十七条　水行政主管部门的执法人员在依法行使监督检查职责时，发现被检查单位或者个人有违反本条例第十七条第二款、第二十三条、第二十四条、第二十五条、第二十六条、第二十七条、第三十六条、第三十七条规定的违法情形且拒不停止违法行为的，可以依法查封、扣押实施违法行为的工具及机械设备等。
-/

/- 执法权限触发。对所列违法情形依法行使查封扣押权限，以发现违法且拒不停止为条件。 -/
def seizureTriggerRule (listedViolationFound refusedToStop : Bool) : Bool := listedViolationFound && refusedToStop
theorem seizureTrigger (refusedToStop : Bool) (h : seizureTriggerRule false refusedToStop = true) : False := by
  simp [seizureTriggerRule] at h
example : seizureTriggerRule true true = true := by decide
example : seizureTriggerRule true false = false := by decide

end LocalLaw.«河南省».«开封市».«开封市河湖保护管理条例»

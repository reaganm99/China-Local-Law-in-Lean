import Std

/- 《宁波市地名管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-08-18
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例»

/- 原文
第十四条　除本条例第十二条、第十三条外，其他具有重要地理方位意义的交通运输、水利、电力、通信、气象等设施的命名和更名，在征求所在地县级以上人民政府意见后，由专业主管部门批准。
-/

/- 其他设施的命名和更名。设施具有重要地理方位意义且不属于第十二、十三条时，征求所在地县级以上人民政府意见后进入专业主管部门批准环节 -/
def facilityApprovalCondition
    (importantLocation coveredByArticle12 coveredByArticle13 consulted : Bool) : Bool :=
  importantLocation && !coveredByArticle12 && !coveredByArticle13 && consulted

theorem facilityApprovalNeedsConsultation (under12 under13 : Bool) :
    facilityApprovalCondition true under12 under13 false = false := by
  cases under12 <;> cases under13 <;> decide

example : facilityApprovalCondition true false false true = true := by decide
example : facilityApprovalCondition true false true true = false := by decide

/- 原文
第二十六条　本条例所称历史地名，包括：
（一）具有历史文化价值的地名；
（二）具有纪念意义的地名；
（三）历史悠久或者其他使用五十年以上的地名。
-/

/- 历史地名的认定。历史文化价值、纪念意义、历史悠久或使用满五十年，任一条件成立即可 -/
def historicalName (culturalValue commemorative longHistory : Bool) (yearsUsed : Nat) : Bool :=
  culturalValue || commemorative || longHistory || decide (50 ≤ yearsUsed)

theorem fiftyYearsQualifies (years : Nat) (h : 50 ≤ years) :
    historicalName false false false years = true := by
  simp [historicalName, h]

example : historicalName false false false 50 = true := by decide
example : historicalName false false false 49 = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例»


/- 《宁波市地名管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-08-18
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例».Extra18

/- 原文
第十八条　符合本条例规定，经批准和审定的地名为标准地名。
本条例实施前已经使用并由市和县（市）地名行政主管部门编入地名志（图、录、典）的地名，视为标准地名。
-/

/- 标准地名及既有地名。经规定程序批准审定或施行前已用且经主管部门纳入地名志图录典者均为标准。 -/
def ningboStandardPlaceName (approvedAndReviewedAsRequired usedBeforeEffective compiledByAuthorities : Bool) : Bool :=
  approvedAndReviewedAsRequired || (usedBeforeEffective && compiledByAuthorities)
theorem ningboLegacyPlaceNameIff (usedBeforeEffective compiledByAuthorities : Bool) :
    ningboStandardPlaceName false usedBeforeEffective compiledByAuthorities = true ↔
    usedBeforeEffective = true ∧ compiledByAuthorities = true := by
  simp [ningboStandardPlaceName, Bool.and_eq_true]
example : ningboStandardPlaceName false true true = true := by decide
example : ningboStandardPlaceName false true false = false := by decide

/- 原文
第三十八条　市和区（县、市）地名行政主管部门对地名命名开展监督检查，发现违反本条例规定情形的，及时依法处理，并通过政府网站、政务新媒体以及报刊、广播、电视等便于社会公众知晓的途径向社会公布。
-/

/- 命名监督与披露。主管部门监督检查，违法时及时依法处置，并以公众易知渠道公布。 -/
def placeNameEnforcement (violationFound timelyLawfulHandling publicReleaseThroughAccessibleChannel : Bool) : Bool :=
  !(violationFound) || (timelyLawfulHandling && publicReleaseThroughAccessibleChannel)
theorem placeNameEnforcementRequired (timelyLawfulHandling publicReleaseThroughAccessibleChannel : Bool) :
    placeNameEnforcement true timelyLawfulHandling publicReleaseThroughAccessibleChannel = true ↔ timelyLawfulHandling = true ∧ publicReleaseThroughAccessibleChannel = true := by
  simp [placeNameEnforcement, Bool.and_eq_true]
example : placeNameEnforcement true true true = true := by decide
example : placeNameEnforcement true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市地名管理条例».Extra18

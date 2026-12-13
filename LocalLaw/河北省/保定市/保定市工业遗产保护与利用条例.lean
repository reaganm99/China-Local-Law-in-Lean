import Std

/- 《保定市工业遗产保护与利用条例》
保定市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
-/

namespace LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例»

/- 原文
第十四条　工业遗存的所有权人、管理人或者使用人可以向文物行政主管部门申报工业遗产，其他单位或者个人可以向文物行政主管部门推荐工业遗产。
-/

/- 申报与推荐主体。工业遗存的所有权人、管理人或使用人可以申报，其他单位或个人可以推荐 -/
inductive SiteRole where
  | owner
  | manager
  | user
  | other
  deriving DecidableEq

def canApply (role : SiteRole) : Bool :=
  match role with
  | .owner | .manager | .user => true
  | .other => false

def canRecommend (role : SiteRole) : Bool :=
  decide (role = .other)

theorem managerCanApplyAndOthersCanRecommend :
    canApply .manager = true ∧ canRecommend .other = true := by decide

example : canApply .user = true := by decide
example : canApply .other = false := by decide

/- 原文
第二十九条　不可移动的工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告市文物行政主管部门。
-/

/- 不可移动工业遗产的权属变更。不可移动工业遗产权属变更时，所有权人应向市文物行政主管部门书面报告 -/
def ownerMustReportInWritingToCityAuthority (immovable ownershipChanged : Bool) : Bool :=
  immovable && ownershipChanged

theorem changedImmovableOwnershipRequiresReport (immovable ownershipChanged : Bool)
    (hImmovable : immovable = true) (hChange : ownershipChanged = true) :
    ownerMustReportInWritingToCityAuthority immovable ownershipChanged = true := by
  simp [ownerMustReportInWritingToCityAuthority, hImmovable, hChange]

example : ownerMustReportInWritingToCityAuthority true true = true := by decide
example : ownerMustReportInWritingToCityAuthority false true = false := by decide
example : ownerMustReportInWritingToCityAuthority true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例»


/- 《保定市工业遗产保护与利用条例》
保定市人民代表大会常务委员会 · 索引公布日 2018-03-29，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
-/

namespace LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例».Extra16

/- 原文
第十六条　符合下列条件之一的工业遗存，市人民政府可以直接认定为市级工业遗产：
（一）建国后"一五"及"二五"期间建设的国有重点工业企业；
（二）文革期间建设的具有较大影响力的国有工业企业；
（三）改革开放以来建设的非常具有代表性的国有工业企业。
-/

/- 市级工业遗产直接认定权限。工业遗存符合三个时期各自的国有企业条件之一时，市政府可以直接认定。 -/
inductive ConstructionPeriod where
  | firstFiveYearPlan | secondFiveYearPlan | culturalRevolution | reformEra | other

def directRecognitionAllowed (period : ConstructionPeriod)
    (stateOwned key influential representative : Bool) : Bool :=
  stateOwned && match period with
  | .firstFiveYearPlan | .secondFiveYearPlan => key
  | .culturalRevolution => influential
  | .reformEra => representative
  | .other => false

theorem anyQualifyingPeriodSuffices :
    directRecognitionAllowed .firstFiveYearPlan true true false false = true ∧
    directRecognitionAllowed .secondFiveYearPlan true true false false = true ∧
    directRecognitionAllowed .culturalRevolution true false true false = true ∧
    directRecognitionAllowed .reformEra true false false true = true := by decide

example : directRecognitionAllowed .reformEra true false false true = true := by decide
example : directRecognitionAllowed .secondFiveYearPlan false true true true = false := by decide

/- 原文
第十九条　工业遗产集中成片，具有一定规模，工业风貌保存完整，能反映出某一历史时期或某种产业类型的典型风貌特色，有较高历史价值的区域，由市人民政府列为工业遗产保护区，进行整体保护与利用。
-/

/- 工业遗产保护区划定。对集中成片、规模达标、风貌完整、能反映典型特色且历史价值较高的区域，由市政府列为保护区并整体保护利用。 -/
def protectedAreaDesignation (clustered sufficientScale intact
    typicalPeriod typicalIndustry highHistoricalValue : Bool) : Bool :=
  intact && clustered && sufficientScale && (typicalPeriod || typicalIndustry) &&
    highHistoricalValue

theorem incompleteCharacterBarsDesignation (cluster scale period industry value : Bool) :
    protectedAreaDesignation cluster scale false period industry value = false := rfl

example : protectedAreaDesignation true true true false true true = true := by decide
example : protectedAreaDesignation true true true false false true = false := by decide

end LocalLaw.«河北省».«保定市».«保定市工业遗产保护与利用条例».Extra16

import Std

/- 《内蒙古自治区实施《中华人民共和国行政复议法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819073506301909123cdf572f4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国行政复议法》办法»

/- 原文
第十八条　当事人认为行政复议人员与本案有利害关系或者有其他关系可能影响公正审理，有权申请行政复议人员回避。
行政复议人员认为自己与本案有利害关系或者有其他关系，应当申请回避。
前两款规定适用于记录员、翻译人员、鉴定人、勘验人。
-/

/- 仅建模回避申请的主体和关系条件。当事人的申请权与工作人员的自行申请义务分别依照其各自认知判断，人员范围包含第三款列举的主体 -/
inductive ReviewRole where
  | reviewer | clerk | interpreter | appraiser | inspector | other
  deriving DecidableEq

def coveredReviewRole : ReviewRole → Bool
  | .other => false
  | _ => true

def partyMayRequestRecusal (role : ReviewRole)
    (believesInterest believesOtherRelationship believesFairnessAtRisk : Bool) : Bool :=
  coveredReviewRole role &&
    (believesInterest || (believesOtherRelationship && believesFairnessAtRisk))

def staffMustRequestRecusal (role : ReviewRole)
    (believesInterest believesOtherRelationship : Bool) : Bool :=
  coveredReviewRole role && (believesInterest || believesOtherRelationship)

theorem otherRelationshipDistinguishesRecusalTests (role : ReviewRole)
    (covered : coveredReviewRole role = true) (fairnessAtRisk : Bool) :
    partyMayRequestRecusal role false true fairnessAtRisk = fairnessAtRisk ∧
      staffMustRequestRecusal role false true = true := by
  simp [partyMayRequestRecusal, staffMustRequestRecusal, covered]

example : partyMayRequestRecusal .clerk false true true = true := by decide
example : partyMayRequestRecusal .appraiser false true false = false := by decide
example : staffMustRequestRecusal .inspector false true = true := by decide
example : staffMustRequestRecusal .other true true = false := by decide

/- 原文
第三十条　违反本办法规定的行为，《中华人民共和国行政复议法》和国家有关法律、法规已经作出规定的，从其规定。
-/

/- 仅建模转致适用条件。行为须违反本办法，且行政复议法或其他有关国家法律法规已有规定 -/
def referToNationalReviewRule
    (violatesMeasures reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates : Bool) : Bool :=
  violatesMeasures && (reviewLawAlreadyRegulates || otherNationalRuleAlreadyRegulates)

theorem eitherNationalRuleTriggersReferral
    (reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates : Bool) :
    referToNationalReviewRule true reviewLawAlreadyRegulates otherNationalRuleAlreadyRegulates = true ↔
      reviewLawAlreadyRegulates = true ∨ otherNationalRuleAlreadyRegulates = true := by
  cases reviewLawAlreadyRegulates <;> cases otherNationalRuleAlreadyRegulates <;> decide

example : referToNationalReviewRule true false true = true := by decide
example : referToNationalReviewRule true false false = false := by decide
example : referToNationalReviewRule false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国行政复议法》办法»

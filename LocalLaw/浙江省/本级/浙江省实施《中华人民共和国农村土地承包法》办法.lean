import Std

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2009-12-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国农村土地承包法》办法»

/- 原文
第十五条　承包期内，妇女结婚，在新居住地无承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地无承包地的，发包方不得收回其原承包地。
因结婚男方到女方家落户的，适用前款规定。
-/

/- 承包期内原承包地收回限制。婚姻变动后，依据变动类型、居住地和新居住地的承包地状况确定保护。 -/
def maritalRecoveryBarred (inTerm marriage divorceOrWidowhood
    staysInOriginalResidence hasLandInNewResidence : Bool) : Bool :=
  inTerm && ((marriage && !hasLandInNewResidence) ||
    (divorceOrWidowhood && (staysInOriginalResidence || !hasLandInNewResidence)))

theorem originalResidencePreservesContract (hasLandInNewResidence : Bool) :
    maritalRecoveryBarred true false true true hasLandInNewResidence = true := by
  cases hasLandInNewResidence <;> decide

example : maritalRecoveryBarred true true false false false = true := by decide
example : maritalRecoveryBarred true false true false true = false := by decide
example : maritalRecoveryBarred false true false false false = false := by decide

/- 原文
第四十五条　农村土地承包纠纷仲裁委员会对受理的生产季节性强且权利义务关系明确的土地承包纠纷，经当事人申请，可以先行裁定采取必要措施，保证农业生产正常进行。
-/

/- 土地承包纠纷仲裁中的先行措施。以已受理、生产季节性强、权利义务关系明确及当事人申请为条件。 -/
def eligibleForPriorMeasures (accepted seasonal clearRights requested : Bool) : Bool :=
  accepted && seasonal && clearRights && requested

theorem priorMeasuresRequireClarityAndRequest (accepted seasonal clearRights requested : Bool)
    (eligible : eligibleForPriorMeasures accepted seasonal clearRights requested = true) :
    clearRights = true ∧ requested = true := by
  cases accepted <;> cases seasonal <;> cases clearRights <;> cases requested <;>
    simp_all [eligibleForPriorMeasures]

example : eligibleForPriorMeasures true true true true = true := by decide
example : eligibleForPriorMeasures true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国农村土地承包法》办法»

import Std

/- 《杭州市社会信用条例》
杭州市人民代表大会常务委员会 · 索引公布日 2022-06-06，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市社会信用条例»

/- 原文
第十四条　认定失信行为应当以下列具有法律效力的文书为依据：
（一）生效的司法裁判文书、仲裁文书；
（二）生效的行政处罚、行政裁决等行政行为决定文书；
（三）法律、法规或者国家有关规定可以作为失信行为认定依据的其他文书。
对受自然灾害或者疫情等不可抗力影响导致的违法违约行为以及非主观故意、轻微违法违约行为是否属于失信行为，应当宽容、审慎进行认定、记录。
-/

/- 失信行为认定的文书依据。认定依据须为具有法律效力的司法裁判、仲裁、行政行为决定或者依规定可用的其他文书 -/
inductive CreditFindingDocument where
  | judicialDecision | arbitrationDecision | administrativeDecision
  | other (authorizedByRule : Bool)

def maySupportCreditFinding (document : CreditFindingDocument) (legallyEffective : Bool) :
    Bool :=
  legallyEffective && (match document with
    | .judicialDecision | .arbitrationDecision | .administrativeDecision => true
    | .other authorizedByRule => authorizedByRule)

theorem ineffectiveDocumentCannotSupportFinding (document : CreditFindingDocument) :
    maySupportCreditFinding document false = false := rfl

example : maySupportCreditFinding .arbitrationDecision true = true := by decide
example : maySupportCreditFinding (.other false) true = false := by decide

/- 原文
第十九条　社会信用主管部门会同行业领域信用管理部门每年度编制社会信用信息政务应用清单，并向社会公布。
社会信用主管部门、行业领域信用管理部门应当按照政务应用清单，在政府采购、招标投标、行政审批、市场准入、资质审核等事项中，依法查询使用社会信用信息或者信用报告。
-/

/- 清单事项中的信用信息政务应用。社会信用主管部门及行业领域信用管理部门查询使用社会信用信息或信用报告时须符合清单且依法进行 -/
inductive CreditUseAuthority where
  | generalCredit | sectorCredit | other

def coveredCreditUse (authority : CreditUseAuthority) (onList lawful : Bool) : Bool :=
  match authority with
  | .generalCredit | .sectorCredit => onList && lawful
  | .other => false

theorem listedUseRequiresLawfulness (authority : CreditUseAuthority) :
    coveredCreditUse authority true false = false := by
  cases authority <;> rfl

example : coveredCreditUse .sectorCredit true true = true := by decide
example : coveredCreditUse .generalCredit false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市社会信用条例»

import Std

/- 《中国（新疆）自由贸易试验区条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«中国（新疆）自由贸易试验区条例»

/- 原文
第十五条　自治区人民政府，片区所在州、市（地）人民政府（行政公署）根据自贸试验区改革创新需要，依法将有关经济社会管理权限以授权或者委托的方式赋予各片区实施。
各片区根据改革创新需要，可以向自治区人民政府，片区所在州、市（地）人民政府（行政公署）依法申请行使有关经济社会管理权限。
自治区人民政府，片区所在州、市（地）人民政府（行政公署）应当对赋予的经济社会管理权限进行指导、监督，并根据实际情况对赋予的权限进行动态调整。
-/

/- 自贸试验区各片区的经济社会管理权限。符合改革创新需要时，各片区可依法申请行使有关权限。主管政府依法以授权或委托方式赋予权限，并进行指导、监督、动态调整。 -/
inductive GrantMethod where
  | authorization
  | delegation
def mayApplyForPowers (neededForReform lawfulApplication : Bool) : Bool :=
  neededForReform && lawfulApplication
def powerConferred (byCompetentGovernment lawfulGrant : Bool)
    (method : Option GrantMethod) : Bool :=
  byCompetentGovernment && lawfulGrant && method.isSome
theorem application_does_not_establish_grant :
    mayApplyForPowers true true = true ∧ powerConferred true true none = false := by decide
example : powerConferred true true (some .authorization) = true := by decide
example : powerConferred true true (some .delegation) = true := by decide
example : powerConferred false true (some .delegation) = false := by decide

/- 原文
第五十九条　自贸试验区改革创新需要暂时调整或者停止适用有关法律、法规、规章部分规定的，有关部门应当及时提出意见，由制定机关按照法定程序作出决定。
-/

/- 改革创新所需的暂时调整或停止适用。改革创新需要暂时调整或者停止适用有关规定时，有关部门应及时提出意见，由制定机关按照法定程序决定。 -/
def proposalRequired (needsTemporaryChange : Bool) : Bool := needsTemporaryChange
def temporaryChangeProcedureComplete (needsTemporaryChange opinionSubmitted
    decidedByIssuingBody statutoryProcedureFollowed : Bool) : Bool :=
  needsTemporaryChange && opinionSubmitted && decidedByIssuingBody && statutoryProcedureFollowed
theorem proposal_requires_lawful_decision (decided procedure : Bool)
    (h : temporaryChangeProcedureComplete true true decided procedure = true) :
    decided = true ∧ procedure = true := by
  cases decided <;> cases procedure <;> simp_all [temporaryChangeProcedureComplete]
example : temporaryChangeProcedureComplete true true true true = true := by decide
example : temporaryChangeProcedureComplete true true true false = false := by decide
example : temporaryChangeProcedureComplete true true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«中国（新疆）自由贸易试验区条例»

import Std

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

/- 原文
第十七条　人民政府应当在常务委员会举行会议审查和批准决算的一个月前，将上一年度的本级决算草案和决算草案报告提交人民代表大会财政经济委员会进行初步审查，未设财政经济委员会的地方，本级常务委员会主任会议可以授权常务委员会相关工作机构进行初步审查。人民代表大会财政经济委员会或者常务委员会相关工作机构应当向常务委员会提出审查报告。
-/

/- 决算草案初步审查。无财政经济委员会时，相关工作机构须获主任会议授权方可按本条进行初审 -/
def hasPreliminaryReviewRoute (hasFinanceCommittee workingBodyAuthorized : Bool) : Bool :=
  hasFinanceCommittee || (!hasFinanceCommittee && workingBodyAuthorized)

theorem preliminaryReviewRoute (hasFinanceCommittee workingBodyAuthorized : Bool) :
    hasPreliminaryReviewRoute hasFinanceCommittee workingBodyAuthorized = true ↔
      hasFinanceCommittee = true ∨
        (hasFinanceCommittee = false ∧ workingBodyAuthorized = true) := by
  cases hasFinanceCommittee <;> cases workingBodyAuthorized <;> decide

example : hasPreliminaryReviewRoute false true = true := by decide
example : hasPreliminaryReviewRoute false false = false := by decide

/- 原文
第七十二条　依照本办法规定应当向人民代表大会代表通报和向社会公布的事项和内容，由常务委员会秘书长或者指定专人审定签发，由常务委员会相关工作机构负责办理。
-/

/- 通报和公布事项的办理。常务委员会秘书长或指定专人审定签发，由相关工作机构办理 -/
def issuedAndHandled (secretaryGeneral designatedSigner relevantBodyHandled : Bool) : Bool :=
  (secretaryGeneral || designatedSigner) && relevantBodyHandled

theorem issuanceAndHandling (secretaryGeneral designatedSigner relevantBodyHandled : Bool) :
    issuedAndHandled secretaryGeneral designatedSigner relevantBodyHandled = true ↔
      (secretaryGeneral = true ∨ designatedSigner = true) ∧ relevantBodyHandled = true := by
  cases secretaryGeneral <;> cases designatedSigner <;> cases relevantBodyHandled <;> decide

example : issuedAndHandled false true true = true := by decide
example : issuedAndHandled true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

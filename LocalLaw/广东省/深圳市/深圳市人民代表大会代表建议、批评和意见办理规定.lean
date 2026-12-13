import Std

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
深圳市人民代表大会常务委员会 · 索引公布日 2009-10-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会代表建议、批评和意见办理规定»

/- 原文
第四条　本规定所称建议、批评和意见，是指代表向市人民代表大会（以下简称代表大会）或者市人民代表大会常务委员会（以下简称常务委员会）提出的对本市行政区域内各方面工作的书面建议、批评和意见。
-/

/- 书面建议、批评和意见的范围。核对提交人、受文机关、书面形式及市内工作范围 -/
def isCoveredSubmission (byDeputy toAssembly toStandingCommittee written concernsCityWork : Bool) : Bool :=
  byDeputy && (toAssembly || toStandingCommittee) && written && concernsCityWork

theorem oralSubmissionExcluded (deputy assembly committee cityWork : Bool) :
    isCoveredSubmission deputy assembly committee false cityWork = false := by
  simp [isCoveredSubmission]

example : isCoveredSubmission true false true true true = true := by decide
example : isCoveredSubmission true false true false true = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会代表建议、批评和意见办理规定»

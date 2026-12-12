import Std

/- 《上海市遗体捐献条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-12-30，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
-/

namespace LocalLaw.«上海市».«上海市遗体捐献条例»

/- 原文
第十五条　遗体捐献的执行人，可以是捐献人的近亲属或者在工作上、生活上有密切关系的其他自然人，也可以是捐献人生前所在单位、居住地的居（村）民委员会、养老机构或者其他有关单位。
-/

/- 遗体捐献执行人资格。执行人可为近亲属、工作或生活上有密切关系的其他自然人、生前所在单位、居住地居（村）民委员会、养老机构或其他有关单位。 -/
def executorEligible (closeRelative closeAtWork closeInLife formerEmployer
    localCommittee elderCareInstitution otherRelatedUnit : Bool) : Bool :=
  closeRelative || closeAtWork || closeInLife || formerEmployer ||
    localCommittee || elderCareInstitution || otherRelatedUnit

theorem unrelatedCandidateIneligible :
    executorEligible false false false false false false false = false := by decide

example : executorEligible false false false false true false false = true := by decide
example : executorEligible false false true false false false false = true := by decide
example : executorEligible false false false false false false false = false := by decide

end LocalLaw.«上海市».«上海市遗体捐献条例»

import Std

/- 《广州市预防职务犯罪条例》
广州市人民代表大会常务委员会 · 索引公布日 2014-08-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed79c52d36
-/

namespace LocalLaw.«广东省».«广州市».«广州市预防职务犯罪条例»

/- 原文
第八条　预防职务犯罪以国家机关和有关单位中担任领导职务的工作人员和重要领域、关键环节的工作人员以及职务犯罪易发、多发岗位的工作人员为重点对象。
-/

/- 预防工作的重点对象。将有关单位人员中的领导职务、重要领域、关键环节以及职务犯罪易发或多发岗位分别列入重点对象。 -/
def preventionPriority (coveredUnit leadership importantField criticalStage offenseProne frequentOffenses : Bool) : Bool :=
  coveredUnit && (leadership || importantField || criticalStage || offenseProne || frequentOffenses)

theorem coveredLeaderIsPreventionPriority (importantField criticalStage offenseProne frequentOffenses : Bool) :
    preventionPriority true true importantField criticalStage offenseProne frequentOffenses = true := rfl

example : preventionPriority true false false false true false = true := rfl
example : preventionPriority true false false false false false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市预防职务犯罪条例»

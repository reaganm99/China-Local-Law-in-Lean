import Std

/- 《邢台市工业遗产保护与利用条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例»

/- 原文
第十八条　对于体现本市工业特色的工业遗存给予优先认定。
对具有一定历史影响的，小、多、散的工业遗存，可以以集群的形式予以认定。
-/

/- 第二款集群认定方式。具有一定历史影响并且小、多、散的工业遗存可以采用集群认定方式 -/
def clusterEligible (historical small numerous dispersed : Bool) : Bool :=
  historical && small && numerous && dispersed

theorem clusterNeedsHistoricalInfluence (historical : Bool) :
    clusterEligible historical true true true = historical := by cases historical <;> decide

example : clusterEligible true true true true = true := by decide
example : clusterEligible true true true false = false := by decide

/- 原文
第三十条　工业遗产核心物项损毁并无法修复，不再符合认定条件，需移出工业遗产名录的，按照程序报市人民政府批准后实施。原工业遗产所有权人及有关方面不得继续使用"邢台市工业遗产"字样和相关标志、标识。
-/

/- 名录移出程序。核心物项损毁且不能修复、遗产不再符合认定条件且需移出时，报经市人民政府批准后实施 -/
def removalMayProceed
    (coreDamaged repairable stillQualified removalNeeded cityApproved : Bool) : Bool :=
  coreDamaged && !repairable && !stillQualified && removalNeeded && cityApproved

theorem removalRequiresCityApproval (approved : Bool) :
    removalMayProceed true false false true approved = approved := by cases approved <;> decide

example : removalMayProceed true false false true true = true := by decide
example : removalMayProceed true true false true true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例»

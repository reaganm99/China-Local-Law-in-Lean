import Std

/- 《临汾市体育设施建设和管理办法》
临汾市人民代表大会常务委员会 · 索引公布日 2020-12-12，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市体育设施建设和管理办法»

/- 原文
第十九条　机关、学校、社会团体以及其他企事业单位的内部体育设施应当在不影响工作、教学、生产秩序，确保安全的前提下向社会开放。
-/

/- 内部体育设施开放。工作、教学、生产秩序均不受影响且安全得到保障时，应向社会开放 -/
def openingPrerequisites (workUnaffected teachingUnaffected productionUnaffected safetyEnsured : Bool) : Bool :=
  workUnaffected && teachingUnaffected && productionUnaffected && safetyEnsured

theorem openingPrerequisitesExcludeTeachingDisruption (work production safety : Bool) :
    openingPrerequisites work false production safety = false := by
  simp [openingPrerequisites]

example : openingPrerequisites true true true true = true := by decide
example : openingPrerequisites true true true false = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市体育设施建设和管理办法»

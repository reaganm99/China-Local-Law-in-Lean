import Std

/- 《天水市海绵城市建设管理条例》
天水市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市海绵城市建设管理条例»

/- 原文
第二十五条　建设项目的建设、勘察、设计、施工、监理、工程质量检测、施工图审查等单位违反本条例规定的行为，依照有关规定纳入建筑市场信用记录。
-/

/- 建设项目单位违规行为的信用记录。属于条文所列建设项目单位范围且违反本条例的行为，应依有关规定纳入建筑市场信用记录。 -/
def creditRecordingTriggered (coveredProjectEntity violatesRegulation : Bool) : Bool :=
  coveredProjectEntity && violatesRegulation

theorem violationRequiredForCreditRecording (e : Bool) :
    creditRecordingTriggered e false = false := by
  cases e <;> decide

example : creditRecordingTriggered true true = true := by decide
example : creditRecordingTriggered true false = false := by decide

/- 原文
第二十八条　本条例所称规划区，是指城市、县城、乡镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。
-/

/- 规划区的地域构成。城市、县城、乡镇和村庄的建成区，以及因城乡建设和发展需要必须实行规划控制的区域，均属于规划区。 -/
def isPlanningArea (listedBuiltUpArea controlRequiredForDevelopment : Bool) : Bool :=
  listedBuiltUpArea || controlRequiredForDevelopment

theorem requiredPlanningControlSuffices (b : Bool) :
    isPlanningArea b true = true := by
  cases b <;> decide

example : isPlanningArea false true = true := by decide
example : isPlanningArea false false = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市海绵城市建设管理条例»

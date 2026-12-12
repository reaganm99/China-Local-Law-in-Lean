import Std

/- 《中国（河北）自由贸易试验区条例》
河北省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
-/

namespace LocalLaw.«河北省».«本级».«中国（河北）自由贸易试验区条例»

/- 原文
第七条　在不同宪法、法律法规相抵触的前提下，鼓励公民、法人和非法人组织在自贸试验区开展改革创新活动。
自贸试验区应当建立健全以支持创新为导向的容错纠错机制，在自贸试验区内进行改革创新未能实现预期目标，但是符合改革方向，决策程序符合法律、法规、规章规定，未牟取不正当利益的，对有关单位和个人不作负面评价，免于追究相关责任。
-/

/- 第二款的容错条件。区内改革创新未达预期目标，仍须符合改革方向、程序合规且未牟取不正当利益 -/
def reformTolerance (inZone missedGoal rightDirection lawfulProcedure improperGain : Bool) : Bool :=
  inZone && missedGoal && rightDirection && lawfulProcedure && !improperGain

theorem improperGainDefeatsTolerance (inZone missedGoal rightDirection lawfulProcedure : Bool) :
    reformTolerance inZone missedGoal rightDirection lawfulProcedure true = false := by
  simp [reformTolerance]

example : reformTolerance true true true true false = true := by decide
example : reformTolerance true true true false false = false := by decide

/- 原文
第五十条　本省制定有关自贸试验区的地方性法规、政府规章、规范性文件，应当主动公开草案内容，征求社会公众、相关行业组织和企业等方面的意见；在公布和实施之间，应当预留合理期限，作为实施准备期，但因紧急情况等原因需要立即施行的除外。
-/

/- 公布至实施之间的准备期。涉及试验区的本省地方性法规、政府规章及规范性文件须预留合理准备期，因紧急情况等原因需要立即施行的除外 -/
inductive ZoneInstrument where
  | localRegulation
  | governmentRule
  | normativeDocument
  | other

def requiresPreparation (kind : ZoneInstrument) (zoneRelated immediateRequired : Bool) : Bool :=
  match kind with
  | .localRegulation | .governmentRule | .normativeDocument =>
    zoneRelated && !immediateRequired
  | .other => false

theorem ordinaryMeasureRequiresPreparation (kind : ZoneInstrument) (covered : kind ≠ .other) :
    requiresPreparation kind true false = true := by
  cases kind <;> simp_all [requiresPreparation]

example : requiresPreparation .normativeDocument true false = true := by decide
example : requiresPreparation .governmentRule true true = false := by decide

end LocalLaw.«河北省».«本级».«中国（河北）自由贸易试验区条例»

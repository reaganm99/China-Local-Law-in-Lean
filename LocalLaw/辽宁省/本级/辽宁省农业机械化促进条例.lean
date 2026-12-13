import Std

/- 《辽宁省农业机械化促进条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612853ff42138b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省农业机械化促进条例»

/- 原文
第三十一条　农业机械使用者应当遵守农业机械安全操作规程，并告知随机作业人员安全操作知识。
实行登记制度的农业机械驾驶、操作人员应当按照国家规定考试合格取得驾驶、操作证后，方可驾驶操作。驾驶、操作证应当依法定期进行审验。
-/

/- 实行登记制度的农业机械的驾驶、操作资格。驾驶、操作人员须按国家规定考试合格并取得驾驶、操作证后方可驾驶操作。 -/
def registeredOperationEligible (examPassed credentialObtained : Bool) : Prop :=
  examPassed = true ∧ credentialObtained = true

theorem registeredOperationRequiresCredential (examPassed : Bool) :
    ¬ registeredOperationEligible examPassed false := by
  intro h
  cases h.2

example : registeredOperationEligible true true := by
  unfold registeredOperationEligible
  decide

example : ¬ registeredOperationEligible true false := by
  unfold registeredOperationEligible
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省农业机械化促进条例»

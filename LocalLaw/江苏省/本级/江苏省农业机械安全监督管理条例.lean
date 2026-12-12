import Std

/- 《江苏省农业机械安全监督管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2013-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农业机械安全监督管理条例»

/- 原文
第二十六条　拖拉机驾驶培训实行社会化。拖拉机驾驶培训机构应当具备国家规定的与其培训活动相适应的场地、设备、人员、规章制度等条件，取得省农业机械化主管部门颁发的驾驶培训资格证书，方可从事相关培训活动。
-/

/- 拖拉机驾驶培训机构的行政资格。核对机构场地、设备、人员、制度等国家规定条件及省级驾驶培训资格证书。 -/
def trainingQualified (venue equipment staff rules otherConditions certificate : Bool) : Bool :=
  venue && equipment && staff && rules && otherConditions && certificate

theorem certificate_required_for_training_qualification
    (venue equipment staff rules otherConditions : Bool) :
    trainingQualified venue equipment staff rules otherConditions false = false := by
  simp [trainingQualified]

example : trainingQualified true true true true true true = true := rfl
example : trainingQualified true true false true true true = false := rfl

/- 原文
第三十四条　农业机械事故应当由两名以上农业机械事故处理人员处理；无人员伤亡或者直接经济损失一千元以下的农业机械事故，可以由一名农业机械事故处理人员处理。
-/

/- 事故处理人员配备。通常至少配备两名处理人员。无人伤亡或直接经济损失符合条文所列金额条件时，可由一名处理。金额条件作为外部判定输入。 -/
def handlerCountAllowed (noInjuryOrDeath lossMeetsThreshold : Bool) (handlers : Nat) : Bool :=
  decide (2 ≤ handlers) ||
    (decide (handlers = 1) && (noInjuryOrDeath || lossMeetsThreshold))

theorem one_handler_requires_exception (noInjuryOrDeath lossMeetsThreshold : Bool) :
    handlerCountAllowed noInjuryOrDeath lossMeetsThreshold 1 =
      (noInjuryOrDeath || lossMeetsThreshold) := by
  simp [handlerCountAllowed]

example : handlerCountAllowed false true 1 = true := rfl
example : handlerCountAllowed false false 1 = false := rfl
example : handlerCountAllowed false false 2 = true := rfl

end LocalLaw.«江苏省».«本级».«江苏省农业机械安全监督管理条例»

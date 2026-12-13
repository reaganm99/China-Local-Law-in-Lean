import Std

/- 《随州市机动车停车条例》
随州市人民代表大会常务委员会 · 索引公布日 2019-06-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
-/

namespace LocalLaw.«湖北省».«随州市».«随州市机动车停车条例»

/- 原文
第二十一条　居住小区的停车设施不能满足业主停车需求的，按照物业管理相关法律、法规规定，可以统筹利用业主共有场地建设临时停车设施。
居住小区确因内部及周边停车设施无法满足停车需求，由城市管理执法部门会同公安机关交通管理、住房和城乡建设、自然资源和规划等相关部门，按照规定在居住小区周边快速路、主干路主道以外的道路设置道路停车泊位，明示临时停放时段。
-/

/- 居住小区周边道路停车泊位。小区内部及周边停车设施确实无法满足需求时，可由有关部门按规定在周边道路设置道路停车泊位，快速路和主干路主道除外，须明示临时停放时段。 -/
def roadsideBayConditionsMet
    (supplyInsufficient surroundingRoad expressway arterialMainLane
      temporaryHoursDisplayed : Bool) : Bool :=
  supplyInsufficient && surroundingRoad && !expressway && !arterialMainLane &&
    temporaryHoursDisplayed

theorem expresswaysAndArterialMainLanesExcluded
    (insufficient surrounding posted expressway arterial : Bool)
    (excluded : expressway = true ∨ arterial = true) :
    roadsideBayConditionsMet insufficient surrounding expressway arterial posted = false := by
  rcases excluded with h | h <;> simp [roadsideBayConditionsMet, h]

example : roadsideBayConditionsMet true true false false true = true := rfl
example : roadsideBayConditionsMet true true false false false = false := rfl
example : roadsideBayConditionsMet true true false true true = false := rfl

/- 原文
第三十二条　违反本条例第二十五条规定的，按下列规定处理：
（一）未在显著位置明示设施名称、服务项目、收费标准、车位数量和监督电话等事项的，由城市管理执法部门责令限期改正；逾期未改正的，处3000元以上8000元以下的罚款；
（二）擅自改变停车设施用途的，由城市管理执法部门责令限期改正、恢复原状;逾期未改正的，处3000元以上8000元以下的罚款。
-/

/- 停车设施标示或用途违规逾期未改正的罚款。未按规定显著明示有关事项或擅自改变用途，经责令改正逾期未改正的，罚款为三千元以上八千元以下。 -/
def parkingFacilityFineAllowed
    (missingDisplay unauthorizedRepurposing notCorrectedByDeadline : Bool)
    (amount : Nat) : Bool :=
  (missingDisplay || unauthorizedRepurposing) && notCorrectedByDeadline &&
    decide (3000 ≤ amount ∧ amount ≤ 8000)

theorem bothFineEndpointsIncluded (missingDisplay unauthorizedRepurposing : Bool)
    (violation : (missingDisplay || unauthorizedRepurposing) = true) :
    parkingFacilityFineAllowed missingDisplay unauthorizedRepurposing true 3000 = true ∧
    parkingFacilityFineAllowed missingDisplay unauthorizedRepurposing true 8000 = true := by
  simp [parkingFacilityFineAllowed, violation]

example : parkingFacilityFineAllowed true false true 3001 = true := rfl
example : parkingFacilityFineAllowed false true true 8001 = false := rfl
example : parkingFacilityFineAllowed true false false 3000 = false := rfl

end LocalLaw.«湖北省».«随州市».«随州市机动车停车条例»


/- 《随州市机动车停车条例》
随州市人民代表大会常务委员会 · 索引公布日 2019-06-26，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039
-/

namespace LocalLaw.«湖北省».«随州市».«随州市机动车停车条例».Extra14

/- 原文
第十四条　利用人民防空工程建设停车设施，不得影响战时防空功能。
-/

/- 利用人民防空工程建设停车设施时保护战时防空功能的义务。工程用于建设停车设施且影响战时防空功能时，违反本条；是否影响作为给定事实。 -/
def wartimeFunctionViolation (usesCivilDefenseWorksForParking affectsWartimeFunction : Bool) : Bool :=
  usesCivilDefenseWorksForParking && affectsWartimeFunction

theorem wartimeFunctionViolationIffAffected
    {usesCivilDefenseWorksForParking affectsWartimeFunction : Bool}
    (covered : usesCivilDefenseWorksForParking = true) :
    wartimeFunctionViolation usesCivilDefenseWorksForParking affectsWartimeFunction = true ↔
      affectsWartimeFunction = true := by
  subst usesCivilDefenseWorksForParking
  rfl

example : wartimeFunctionViolation true true = true := by decide
example : wartimeFunctionViolation true false = false := by decide
example : wartimeFunctionViolation false true = false := by decide

end LocalLaw.«湖北省».«随州市».«随州市机动车停车条例».Extra14

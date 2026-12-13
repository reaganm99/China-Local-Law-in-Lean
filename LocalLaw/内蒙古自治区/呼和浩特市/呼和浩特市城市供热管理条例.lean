import Std

/- 《呼和浩特市城市供热管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2023-12-13，施行日 2023-12-13
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市供热管理条例»

/- 原文
第九条　因城市规划、建设、环保等原因需要拆除、改造原有供热设施的，建设单位应当与供热行政主管部门协商、确定替代热源，热源单位和原供热单位应当在规定期限内配合完成。
-/

/- 因规划、建设、环保等原因需拆除或改造原有供热设施。建设单位须与供热行政主管部门协商并确定替代热源，热源单位和原供热单位须在规定期限内配合完成 -/
def replacementDutiesMet
    (consulted replacementChosen sourceCooperatedOnTime originalCooperatedOnTime : Prop) :
    Prop :=
  consulted ∧ replacementChosen ∧ sourceCooperatedOnTime ∧ originalCooperatedOnTime

theorem replacementRequiresBothProviders :
    ¬ replacementDutiesMet True True False True ∧
    ¬ replacementDutiesMet True True True False := by
  simp [replacementDutiesMet]

example : replacementDutiesMet True True True True := by
  simp [replacementDutiesMet]
example : ¬ replacementDutiesMet True False True True := by
  simp [replacementDutiesMet]

/- 原文
第二十七条　因下列情形之一，热用户室内温度达不到规定标准的，供热单位不承担相应责任：
（一）室内供热设施不能正常使用的；
（二）未采取正常保温措施的；
（三）擅自改变室内供热设施、增加供热面积、改变用热性质的；
（四）室内装修或者其他设施严重遮挡散热器，影响供热效果的；
（五）未按照规定交纳热费的；
（六）拒绝、阻挠供热单位正常检修、抢修的。
因上述原因给其他热用户造成损失的，由责任人负责赔偿。
-/

/- 第一款第二、四项的对应责任免除。室温未达标且系未采取正常保温措施，或系严重遮挡散热器并影响供热效果时，供热单位不承担相应责任 -/
def heatLiabilityExemption
    (belowStandard causedByMissingInsulation causedByObstruction severeObstruction affectsHeating :
      Prop) : Prop :=
  belowStandard ∧
    (causedByMissingInsulation ∨ (causedByObstruction ∧ severeObstruction ∧ affectsHeating))

theorem obstructionNeedsEffectAndShortfall :
    ¬ heatLiabilityExemption True False True True False ∧
    ¬ heatLiabilityExemption False False True True True := by
  simp [heatLiabilityExemption]

example : heatLiabilityExemption True False True True True := by
  simp [heatLiabilityExemption]
example : ¬ heatLiabilityExemption True False False True True := by
  simp [heatLiabilityExemption]

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市城市供热管理条例»

import Std

/- 《云浮市暴雨灾害防御条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例»

/- 原文
第三十九条　各级人民政府、有关部门及其工作人员在暴雨灾害防御工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，依法从轻、减轻处分。
-/

/- 第一分句，免予或者不予追责问责。本模型取明列的不可抗力情形，核对已依法履行法定职责及损失由不可抗力所致 -/
def qualifiesForForceMajeureExemption (lawfulPerformance lossFromForceMajeure : Bool) : Bool :=
  lawfulPerformance && lossFromForceMajeure

theorem forceMajeureAloneInsufficient :
    qualifiesForForceMajeureExemption false true = false := by decide

example : qualifiesForForceMajeureExemption true true = true := by decide
example : qualifiesForForceMajeureExemption true false = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例»


/- 《云浮市暴雨灾害防御条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例».Extra24

/- 原文
第二十四条　应急响应启动后，市、县（市、区）人民政府应当根据应急响应级别和可能造成的危害，采取下列一项或者多项应急处置措施：
（一）标明暴雨灾害危险区域，划定警戒区，实施相应封闭措施，关闭或者限制使用易受暴雨灾害危害的场所；
（二）启用应急避难场所，组织人员撤离、疏散，有序开展自救互救；
（三）宣布采取停课、停工、停产、停运、停业的一项或者多项；
（四）责令有关部门、单位和各类应急救援队伍等进入应急待命状态；
（五）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
（六）法律、法规规定以及应急预案要求的其他防护性、保护性措施。
-/

/- 第二十四条，应急响应启动后的市、县（市、区）人民政府。应急响应启动后，政府须根据响应级别与可能危害，采取所列应急处置措施至少一项。列举措施按类别建模，第六项依法律、法规或应急预案判断。 -/
inductive Article24Measure where
  | designateDangerOrRestrictSites
  | activateSheltersOrOrganizeEvacuation
  | announceOneOrMoreSuspensions
  | orderEmergencyStandby
  | mobilizeResourcesAndSecureSupplies
  | otherRequiredProtectiveMeasure

def article24Complies (responseStarted matchesLevel matchesPotentialHarm : Bool)
    (measures : List Article24Measure) : Prop :=
  responseStarted = true →
    matchesLevel = true ∧ matchesPotentialHarm = true ∧ measures ≠ []

theorem article24_empty_response_fails (matchesLevel matchesPotentialHarm : Bool) :
    ¬ article24Complies true matchesLevel matchesPotentialHarm [] := by
  intro h
  exact (h rfl).2.2 rfl

example : article24Complies true true true [.orderEmergencyStandby] := by
  intro _
  exact ⟨rfl, rfl, by simp⟩

example : ¬ article24Complies true true false [.orderEmergencyStandby] := by
  intro h
  cases (h rfl).2.1

example : ¬ article24Complies true true true [] :=
  article24_empty_response_fails true true

end LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例».Extra24

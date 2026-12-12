import Std

/- 《浙江省气象条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
-/

namespace LocalLaw.«浙江省».«本级».«浙江省气象条例»

/- 原文
第二十六条　下列气象设施建设项目，在项目报批前，应当征求省级以上气象主管机构的意见：
（一）新建气象探测、通信、预警、预报、联防等全省性布点项目；
（二）国家和省规定的其他项目。
-/

/- 项目报批前征求意见。新建全省性气象布点项目，或国家和省规定的其他项目，应在报批前征求省级以上气象主管机构意见。 -/
def requiresMeteorologicalConsultation
    (newProject provinceWideNetwork otherwiseDesignated : Bool) : Bool :=
  (newProject && provinceWideNetwork) || otherwiseDesignated

theorem designatedProjectRequiresConsultation (newProject provinceWideNetwork : Bool) :
    requiresMeteorologicalConsultation newProject provinceWideNetwork true = true := by
  simp [requiresMeteorologicalConsultation]

example : requiresMeteorologicalConsultation true true false = true := by decide
example : requiresMeteorologicalConsultation false false true = true := by decide
example : requiresMeteorologicalConsultation true false false = false := by decide

/- 原文
第三十二条　在气象探测环境保护范围内新建、扩建、改建建设工程，建设单位在申请建设用地规划许可和建设工程规划许可前应当依法征得气象主管机构同意。
-/

/- 保护范围内建设工程申请许可。保护范围内新建、扩建或改建建设工程，在申请建设用地规划许可及建设工程规划许可前应依法征得气象主管机构同意。 -/
inductive ConstructionWork where
  | newBuild | expansion | reconstruction | other

def needsConsentBeforePlanningPermit (withinProtectedArea : Bool)
    (work : ConstructionWork) : Bool :=
  withinProtectedArea && (match work with
    | .newBuild | .expansion | .reconstruction => true
    | .other => false)

theorem expansionWithinProtectedAreaRequiresConsent :
    needsConsentBeforePlanningPermit true .expansion = true := rfl

example : needsConsentBeforePlanningPermit true .reconstruction = true := by decide
example : needsConsentBeforePlanningPermit false .newBuild = false := by decide
example : needsConsentBeforePlanningPermit true .other = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省气象条例»

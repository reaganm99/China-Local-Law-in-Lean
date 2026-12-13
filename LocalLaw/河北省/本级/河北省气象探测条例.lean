import Std

/- 《河北省气象探测条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
-/

namespace LocalLaw.«河北省».«本级».«河北省气象探测条例»

/- 原文
第九条　重要气象探测设施建设项目应当符合重要气象设施建设规划要求，并在项目建议书和可行性研究报告批准前，征求国务院气象主管机构或者省气象主管机构的意见。
-/

/- 重要气象探测设施建设前置要求。项目须符合建设规划，并在两份文件批准前征求国务院或者省气象主管机构意见 -/
def meetsFacilityProjectRequirements
    (conformsToPlan consultedStateBeforeBothApprovals consultedProvinceBeforeBothApprovals : Bool) : Bool :=
  conformsToPlan && (consultedStateBeforeBothApprovals || consultedProvinceBeforeBothApprovals)

theorem provincialConsultationSufficesWithPlan (consultedState : Bool) :
    meetsFacilityProjectRequirements true consultedState true = true := by
  simp [meetsFacilityProjectRequirements]

example : meetsFacilityProjectRequirements true true false = true := by decide
example : meetsFacilityProjectRequirements false false true = false := by decide
example : meetsFacilityProjectRequirements true false false = false := by decide

/- 原文
第二十三条　新建、扩建、改建建设工程，应当避免危害气象探测环境；确实无法避免的，建设单位应当事先征得省气象主管机构的同意，并采取相应的措施后，方可建设。
-/

/- 建设工程危害气象探测环境时的例外。不能避免危害时，须事先取得省气象主管机构同意并采取相应措施方可建设 -/
def meetsDetectionEnvironmentRequirements
    (avoidsHarm harmUnavoidable priorProvincialConsent measuresTaken : Bool) : Bool :=
  avoidsHarm || (harmUnavoidable && priorProvincialConsent && measuresTaken)

theorem consentAloneInsufficientForUnavoidableHarm :
    meetsDetectionEnvironmentRequirements false true true false = false := by decide

example : meetsDetectionEnvironmentRequirements false true true true = true := by decide
example : meetsDetectionEnvironmentRequirements false true false true = false := by decide
example : meetsDetectionEnvironmentRequirements true false false false = true := by decide

end LocalLaw.«河北省».«本级».«河北省气象探测条例»

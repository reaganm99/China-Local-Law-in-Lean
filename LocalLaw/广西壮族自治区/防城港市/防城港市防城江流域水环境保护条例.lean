import Std

/- 《防城港市防城江流域水环境保护条例》
防城港市人民代表大会常务委员会 · 索引公布日 2021-10-11，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«防城港市防城江流域水环境保护条例»

/- 原文
第十条　生态环境、水行政、农业农村等主管部门在职责范围内履行监督管理职责，逐步建立防城江流域视频监控体系，加强对防城江流域水环境情况监测，定期在政府网站公布有关信息。
-/

/- 防城江流域水环境监测信息公开。有关主管部门在职责范围内加强监测，并定期在政府网站公布有关信息。 -/
def waterMonitoringDisclosureCheck (withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure : Bool) : Bool :=
  withinAssignedDuties && monitoringStrengthened && periodicGovernmentWebsiteDisclosure

theorem waterMonitoringDisclosure (withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure : Bool) :
    waterMonitoringDisclosureCheck withinAssignedDuties monitoringStrengthened periodicGovernmentWebsiteDisclosure = true ↔ withinAssignedDuties = true ∧ monitoringStrengthened = true ∧ periodicGovernmentWebsiteDisclosure = true := by
  simp [waterMonitoringDisclosureCheck, Bool.and_eq_true, and_assoc]

example : waterMonitoringDisclosureCheck true true true = true := by decide
example : waterMonitoringDisclosureCheck true true false = false := by decide

/- 原文
第十六条　沿江集镇、木头滩拦河坝下游至入海口部分区域划定为合理利用区。
-/

/- 防城江合理利用区划定。沿江集镇和木头滩拦河坝下游至入海口的部分区域划入合理利用区。 -/
inductive RiverArea where
  | riversideTown
  | downstream (withinDesignatedPart : Bool)
  | other

def article16ReasonableUseArea (area : RiverArea) : Bool :=
  match area with
  | .riversideTown => true
  | .downstream withinDesignatedPart => withinDesignatedPart
  | .other => false

theorem designatedDownstreamAreaIncluded (selected : Bool) :
    (article16ReasonableUseArea .riversideTown &&
      article16ReasonableUseArea (.downstream selected)) = true ↔ selected = true := by
  cases selected <;> decide

example : article16ReasonableUseArea .riversideTown = true := by decide
example : article16ReasonableUseArea (.downstream false) = false := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«防城港市防城江流域水环境保护条例»

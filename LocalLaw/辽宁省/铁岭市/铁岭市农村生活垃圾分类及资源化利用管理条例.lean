import Std

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-12
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市农村生活垃圾分类及资源化利用管理条例»

/- 原文
第六条　村（居）民委员会在乡（镇）人民政府、街道办事处的指导、支持和帮助下，组织开展本村（社区）生活垃圾的清扫、分类、收集、贮存、运输及利用工作。
（一）通过村（居）民会议，修改完善村规民约（居民公约），建立生活垃圾分类及资源化利用工作制度，将生活垃圾分类及资源化利用工作纳入其中，对农村生活垃圾管理的义务和奖惩等作出约定；
（二）制定本村（社区）生活垃圾分类及资源化利用工作具体落实措施；
（三）组建保洁员队伍，制定保洁员工作职责，并监督实施；配备生活垃圾清扫、分类、投放、收集、运输、处置的设备和工具；
（四）开展环境卫生治理工作，保持村容整洁卫生，建设生活垃圾分类贮存场所；
（五）充分发挥网格员制度优势，对单位、家庭和个人开展生活垃圾分类及资源化利用工作情况进行监督、指导；
（六）法律法规规定的生活垃圾分类及资源化利用工作的其他事项。
-/

/- 村规民约或居民公约中的生活垃圾管理制度。通过村（居）民会议完善村规民约或居民公约，建立并纳入分类及资源化利用制度，约定管理义务和奖惩 -/
def villageCovenantProcess (residentMeeting revisedCovenant establishesSystem
    incorporatesSystem statesDuties statesRewardsAndPenalties : Bool) : Bool :=
  residentMeeting && revisedCovenant && establishesSystem && incorporatesSystem &&
    statesDuties && statesRewardsAndPenalties

theorem villageCovenantRequiresResidentMeeting :
    villageCovenantProcess false true true true true true = false := by decide

example : villageCovenantProcess true true true true true true = true := by decide
example : villageCovenantProcess true true true true false true = false := by decide

/- 原文
第十六条　任何单位和个人都有权对违反本条例的行为进行劝阻、举报和投诉。
县（市、区）人民政府住房和城乡建设行政主管部门、乡（镇）人民政府、街道办事处，应当建立举报投诉制度，公布举报投诉电话、信箱和电子邮箱等。
接到举报的机关应当依法及时处理，并对举报人的相关信息予以保密；对实名举报并查证属实的，给予表扬和奖励。
-/

/- 举报的处理与表扬奖励。受理机关依法及时处理且保密；对实名举报且查证属实的给予表扬和奖励 -/
structure ReportDuties where
  handlePromptly : Bool
  maintainConfidentiality : Bool
  commendAndReward : Bool
deriving DecidableEq

def receivedReportDuties (realName verified : Bool) : ReportDuties :=
  ⟨true, true, realName && verified⟩

theorem unverifiedReportStillHandledConfidentially :
    receivedReportDuties true false = ⟨true, true, false⟩ := by decide

example : receivedReportDuties true true = ⟨true, true, true⟩ := by decide
example : receivedReportDuties false true = ⟨true, true, false⟩ := by decide

/- 原文
第十八条　本条例未规定法律责任的行为，法律法规有相关规定的，从其规定。
-/

/- 未设法律责任时的适用规则。条例未规定该行为的法律责任且法律法规有相关规定时，从其规定 -/
def applyExternalLiabilityRule (localLiabilitySpecified externalProvisionApplies : Bool) : Bool :=
  !localLiabilitySpecified && externalProvisionApplies

theorem noFallbackWithoutApplicableExternalRule (localLiabilitySpecified : Bool) :
    applyExternalLiabilityRule localLiabilitySpecified false = false := by
  cases localLiabilitySpecified <;> decide

example : applyExternalLiabilityRule false true = true := by decide
example : applyExternalLiabilityRule true true = false := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市农村生活垃圾分类及资源化利用管理条例»

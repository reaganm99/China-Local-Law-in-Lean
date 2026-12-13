import Std

/- 《梅州市河道采砂管理条例》
梅州市人民代表大会常务委员会 · 索引公布日 2025-12-17，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
-/

namespace LocalLaw.«广东省».«梅州市».«梅州市河道采砂管理条例»

/- 原文
第五条　镇级河长湖长、村级河长湖长在开展河湖巡查、问题排查整治及其他日常管理工作中，依法做好河道采砂监督工作，发现涉及河道采砂违法违规行为的，及时劝阻、制止，并向上一级河长湖长或者有关主管部门报告。
-/

/- 镇级和村级河长湖长发现采砂违法违规行为后的程序。在日常管理中发现涉及河道采砂的违法违规行为后，应及时劝阻、制止，并向上一级河长湖长或有关主管部门报告。 -/
def sandMiningDiscoveryResponse
    (detected timelyDissuasion timelyIntervention reportToSuperior reportToDepartment : Bool) : Bool :=
  !detected || (timelyDissuasion && timelyIntervention && (reportToSuperior || reportToDepartment))

theorem discoveryRequiresReport
    (dissuaded stopped superior department : Bool)
    (compliant : sandMiningDiscoveryResponse true dissuaded stopped superior department = true) :
    superior = true ∨ department = true := by
  simp [sandMiningDiscoveryResponse, Bool.and_eq_true, Bool.or_eq_true] at compliant
  exact compliant.2

example : sandMiningDiscoveryResponse true true true false true = true := by decide
example : sandMiningDiscoveryResponse true true true false false = false := by decide

/- 原文
第二十五条　国家工作人员参与河道采砂经营活动，或者纵容、包庇河道采砂、运砂违法行为，或者对非法采砂、运砂、停泊等行为不按规定给予行政处罚，或者其他不履行监督管理职责，滥用职权、徇私舞弊、玩忽职守的，依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 国家工作人员参与河道采砂经营的责任分支。以国家工作人员参与河道采砂经营为触发情形，构成犯罪时另追究刑事责任。 -/
def participationAccountability (publicOfficer participated constitutesCrime : Bool) : Bool × Bool :=
  let disciplinaryTrack := publicOfficer && participated
  (disciplinaryTrack, disciplinaryTrack && constitutesCrime)

theorem criminalParticipationTriggersBothTracks :
    participationAccountability true true true = (true, true) := by decide

example : participationAccountability true true false = (true, false) := by decide
example : participationAccountability true false true = (false, false) := by decide

end LocalLaw.«广东省».«梅州市».«梅州市河道采砂管理条例»

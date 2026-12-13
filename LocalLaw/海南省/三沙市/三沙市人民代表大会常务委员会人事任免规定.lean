import Std

/- 《三沙市人民代表大会常务委员会人事任免规定》
三沙市人民代表大会常务委员会 · 索引公布日 2024-01-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市人民代表大会常务委员会人事任免规定»

/- 原文
第二条　市人大常委会行使人事任免权，坚持中国共产党的领导，坚持充分发扬民主，坚持严格依法办事。
-/

/- 依法任免。市人大常委会行使人事任免权须坚持党的领导、充分发扬民主并严格依法办事 -/
def appointmentPrinciples (partyLeadership democraticProcess lawfulProcess : Bool) : Bool := partyLeadership && democraticProcess && lawfulProcess
theorem appointmentPrinciplesRequiresLawfulProcess (partyLeadership democraticProcess lawfulProcess : Bool) (h : appointmentPrinciples partyLeadership democraticProcess lawfulProcess = true) : lawfulProcess = true := by
  simp [appointmentPrinciples, Bool.and_eq_true] at h
  grind

example : appointmentPrinciples true true true = true := by decide
example : appointmentPrinciples true true false = false := by decide

/- 原文
第四条　市人大常委会任免本市国家权力机关中的下列人员：
（一）在市人民代表大会闭会期间，根据市人大常委会主任会议的提名，任免市人民代表大会专门委员会的个别副主任委员和部分委员；
（二）根据市人大常委会主任会议的提名，任免市人大常委会代表资格审查委员会主任委员、副主任委员、委员；
（三）根据市人大常委会主任会议的提名，任免市人大常委会副秘书长、各办事机构和各工作机构负责人。
前款规定的市人民代表大会各专门委员会组成人员的人选，由市人大常委会主任会议在市人民代表大会代表中提名；市人大常委会代表资格审查委员会组成人员的人选，由市人大常委会主任会议在市人大常委会组成人员中提名。
-/

/- 专门委员会个别副主任委员和部分委员。常委会在市人代会闭会期间依主任会议提名任免，候选人为市人大代表 -/
def specialCommitteeAppointment (recess directorsNomination cityDeputy listedRole : Bool) : Bool := recess && directorsNomination && cityDeputy && listedRole
theorem specialCommitteeAppointmentRequiresCityDeputy (recess directorsNomination cityDeputy listedRole : Bool) (h : specialCommitteeAppointment recess directorsNomination cityDeputy listedRole = true) : cityDeputy = true := by
  simp [specialCommitteeAppointment, Bool.and_eq_true] at h
  grind

example : specialCommitteeAppointment true true true true = true := by decide
example : specialCommitteeAppointment true true false true = false := by decide

/- 原文
第五条　市人大常委会任免本市国家行政机关中的下列人员：
（一）在市人民代表大会闭会期间，根据市长的提名，决定个别副市长的任免；
（二）根据市长的提名，决定属于市人民政府组成人员的秘书长、局长、委员会主任的任免，报省人民政府备案。
-/

/- 行政机关任免。个别副市长的任免须闭会和市长提名，所列市政府组成人员的任免须市长提名和报省政府备案 -/
def administrativeAppointment (deputyMayor recess mayorNomination provincialFiling : Bool) : Bool :=
  mayorNomination && (if deputyMayor then recess else provincialFiling)
theorem memberAppointmentRequiresFiling (r m f : Bool) (h : administrativeAppointment false r m f = true) : f = true := by
  simp [administrativeAppointment, Bool.and_eq_true] at h
  exact h.2

example : administrativeAppointment true true true false = true := by decide
example : administrativeAppointment false true true false = false := by decide

/- 原文
第六条　根据市监察委员会主任的提名，任免市监察委员会副主任、委员。
-/

/- 监察机关所列职务。市监察委员会副主任和委员由市监察委员会主任提名后任免 -/
def supervisionAppointment (listedRole commissionChairNomination : Bool) : Bool := listedRole && commissionChairNomination
theorem supervisionAppointmentRequiresCommissionChairNomination (listedRole commissionChairNomination : Bool) (h : supervisionAppointment listedRole commissionChairNomination = true) : commissionChairNomination = true := by
  simp [supervisionAppointment, Bool.and_eq_true] at h
  grind

example : supervisionAppointment true true = true := by decide
example : supervisionAppointment true false = false := by decide

/- 原文
第七条　市人大常委会任免本市国家审判机关中的下列人员：
（一）根据市中级人民法院院长提名，任免市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员；
（二）根据市中级人民法院院长提名，决定任免市三沙群岛人民法院院长，任免市三沙群岛人民法院副院长、庭长、副庭长、审判委员会委员、审判员，任免市三沙群岛人民法院人民陪审员。
-/

/- 两级法院所列职位。市人大常委会依市中院院长提名任免条文列举人选 -/
def judicialAppointment (listedCourtRole intermediateCourtPresidentNomination : Bool) : Bool := listedCourtRole && intermediateCourtPresidentNomination
theorem judicialAppointmentRequiresIntermediateCourtPresidentNomination (listedCourtRole intermediateCourtPresidentNomination : Bool) (h : judicialAppointment listedCourtRole intermediateCourtPresidentNomination = true) : intermediateCourtPresidentNomination = true := by
  simp [judicialAppointment, Bool.and_eq_true] at h
  grind

example : judicialAppointment true true = true := by decide
example : judicialAppointment true false = false := by decide

/- 原文
第八条　市人大常委会任免本市国家检察机关中的下列人员：
（一）根据市人民检察院检察长提名，任免市人民检察院副检察长、检察委员会委员、检察员；
（二）根据市人民检察院检察长提名，决定任免市三沙群岛人民检察院检察长，任免市三沙群岛人民检察院副检察长、检察委员会委员、检察员。
-/

/- 两级检察院所列职位。市人大常委会依市检察院检察长提名任免条文列举人选 -/
def procuratorialAppointment (listedProcuratorialRole cityChiefProcuratorNomination : Bool) : Bool := listedProcuratorialRole && cityChiefProcuratorNomination
theorem procuratorialAppointmentRequiresCityChiefProcuratorNomination (listedProcuratorialRole cityChiefProcuratorNomination : Bool) (h : procuratorialAppointment listedProcuratorialRole cityChiefProcuratorNomination = true) : cityChiefProcuratorNomination = true := by
  simp [procuratorialAppointment, Bool.and_eq_true] at h
  grind

example : procuratorialAppointment true true = true := by decide
example : procuratorialAppointment true false = false := by decide

/- 原文
第九条　在市人民代表大会闭会期间，市人大常委会推选或者决定下列代理人选：
（一）在市人大常委会主任因为健康情况不能工作或者缺位的时候，由市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止；
（二）市长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副市长中决定代理的人选；
（三）市监察委员会主任因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副主任中决定代理的人选；
（四）市中级人民法院院长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副院长中决定代理的人选；
（五）市人民检察院检察长因故不能担任职务的时候，根据市人大常委会主任会议的提名，从副检察长中决定代理的人选。决定代理检察长，须报省人民检察院和省人民代表大会常务委员会备案。
-/

/- 代理检察长决定及备案。闭会期间市检察长不能履职，由主任会议提名副检察长人选，决定后报省检察院及省人大常委会备案 -/
def actingProcuratorProcess (recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling : Bool) : Bool := recess && incapacity && directorsNomination && deputyProcurator && provincialProcuratorFiling && provincialStandingCommitteeFiling
theorem actingProcuratorProcessRequiresProvincialStandingCommitteeFiling (recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling : Bool) (h : actingProcuratorProcess recess incapacity directorsNomination deputyProcurator provincialProcuratorFiling provincialStandingCommitteeFiling = true) : provincialStandingCommitteeFiling = true := by
  simp [actingProcuratorProcess, Bool.and_eq_true] at h
  grind

example : actingProcuratorProcess true true true true true true = true := by decide
example : actingProcuratorProcess true true true true true false = false := by decide

end LocalLaw.«海南省».«三沙市».«三沙市人民代表大会常务委员会人事任免规定»

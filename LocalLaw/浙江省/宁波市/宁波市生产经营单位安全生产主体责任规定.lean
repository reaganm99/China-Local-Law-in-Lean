import Std

/- 《宁波市生产经营单位安全生产主体责任规定》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-02，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市生产经营单位安全生产主体责任规定»

/- 原文
第二十二条　生产经营单位的工会依法对本单位的安全生产工作实施监督，组织从业人员参加安全生产监督管理工作，督促建立和落实安全生产责任制，维护从业人员在安全生产方面的合法权益。
-/

/- 工会职责。按本条分别记录工会依法监督、组织从业人员参与、督促建立和落实责任制、维护从业人员合法权益 -/
def unionDutiesFulfilled (lawfulOversight workerParticipation
    urgedEstablishment urgedImplementation defendedWorkerRights : Bool) : Bool :=
  lawfulOversight && workerParticipation && urgedEstablishment &&
    urgedImplementation && defendedWorkerRights

theorem workerParticipationRequired (oversight establishment implementation rights : Bool) :
    unionDutiesFulfilled oversight false establishment implementation rights = false := by
  simp [unionDutiesFulfilled]

example : unionDutiesFulfilled true true true true true = true := by decide
example : unionDutiesFulfilled true false true true true = false := by decide
example : unionDutiesFulfilled true true true false true = false := by decide

/- 原文
第三十二条　本规定下列用语的含义为：
（一）生产经营单位的主要负责人，是指对本单位生产经营活动负有全面领导责任、具有最终决策权的法定代表人、实际控制人或者其他主要决策人。
（二）生产经营单位的从业人员,是指生产经营单位中从事生产经营活动的所有人员，包括劳动合同制员工、被派遣劳动者、临时聘用人员、中等职业学校以及高等学校的实习学生等。
-/

/- 第一项。主要负责人属于法定代表人、实际控制人或其他主要决策人，并对本单位生产经营活动负有全面领导责任且有最终决策权 -/
def isPrincipalResponsiblePerson (legalRepresentative actualController
    otherPrincipalDecisionMaker comprehensiveLeadership finalDecisionAuthority : Bool) : Bool :=
  (legalRepresentative || actualController || otherPrincipalDecisionMaker) &&
    comprehensiveLeadership && finalDecisionAuthority

theorem finalDecisionAuthorityRequired (representative controller decisionMaker leadership : Bool) :
    isPrincipalResponsiblePerson representative controller decisionMaker leadership false = false := by
  simp [isPrincipalResponsiblePerson]

example : isPrincipalResponsiblePerson false true false true true = true := by decide
example : isPrincipalResponsiblePerson true false false true false = false := by decide
example : isPrincipalResponsiblePerson true false false false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市生产经营单位安全生产主体责任规定»

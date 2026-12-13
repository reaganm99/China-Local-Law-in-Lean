import Std

/- 《信阳市大气污染防治条例》
信阳市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市大气污染防治条例»

/- 原文
第三十八条　信阳高新区、信阳市南湾湖风景区、信阳市上天梯非金属矿管理区、信阳市鸡公山管理区、潢川经济开发区等管委会根据市人民政府授权，依据本条例做好辖区内大气污染防治工作。
-/

/- 管委会履行辖区大气污染防治职责。管委会根据市人民政府授权，依条例在本辖区履行大气污染防治职责。 -/
def airCommitteeDuty (isCoveredCommittee cityAuthorized withinJurisdiction : Bool) : Bool :=
  isCoveredCommittee && cityAuthorized && withinJurisdiction

theorem air_committee_requires_city_authorization (covered within : Bool) :
    airCommitteeDuty covered false within = false := by
  simp [airCommitteeDuty]

example : airCommitteeDuty true true true = true := by decide
example : airCommitteeDuty true true false = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市大气污染防治条例»

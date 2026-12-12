import Std

/- 《南京市国家公祭保障条例》
南京市人民代表大会常务委员会 · 索引公布日 2018-11-29，施行日 2018-12-13
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
-/

namespace LocalLaw.«江苏省».«南京市».«南京市国家公祭保障条例»

/- 原文
第十五条　本市广播、电视、报纸等媒体在国家公祭日当天应当停止刊播一切娱乐性报道或者节目。
本市报纸应当按照要求以黑色封面刊登国家公祭活动相关内容。
-/

/- 国家公祭日的本市媒体。本市媒体在国家公祭日停刊停播娱乐性报道或者节目，本市报纸另有黑色封面刊登义务。 -/
def entertainmentPause (localMedia memorialDay : Bool) : Bool :=
  localMedia && memorialDay

def blackCoverDuty (localNewspaper memorialDay : Bool) : Bool :=
  localNewspaper && memorialDay

theorem local_newspaper_memorial_day (memorialDay : Bool) (h : memorialDay = true) :
    entertainmentPause true memorialDay = true ∧ blackCoverDuty true memorialDay = true := by
  subst memorialDay
  decide

example : entertainmentPause true true = true := by decide
example : entertainmentPause true false = false := by decide
example : blackCoverDuty false true = false := by decide

/- 原文
第二十四条　集体组织参观国家公祭设施时，带队人员应当事先对成员进行礼仪规范的宣讲教育，参观人员应当遵守相关行为规范。
-/

/- 集体组织参观国家公祭设施的带队人员。带队人员须事先向成员宣讲礼仪规范。 -/
def visitBriefingCompliant (groupVisit briefedBeforeVisit : Bool) : Bool :=
  !groupVisit || briefedBeforeVisit

theorem late_briefing_incomplete (groupVisit : Bool) (h : groupVisit = true) :
    visitBriefingCompliant groupVisit false = false := by
  subst groupVisit
  decide

example : visitBriefingCompliant true true = true := by decide
example : visitBriefingCompliant true false = false := by decide
example : visitBriefingCompliant false false = true := by decide

end LocalLaw.«江苏省».«南京市».«南京市国家公祭保障条例»

import Std

/- 《大同市餐厨废弃物管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173460037981837
-/

namespace LocalLaw.«山西省».«大同市».«大同市餐厨废弃物管理条例»

/- 原文
第九条　餐厨废弃物收集、处置设施建设工程竣工后，建设单位应当依法组织竣工验收，验收合格后在规定时限内向住房城乡建设主管部门报送建设工程项目档案，同时报送市城市管理部门备案。 
-/

/- 收集、处置设施建设工程。工程竣工后应组织竣工验收；竣工且验收合格后，应在规定时限内报送档案并备案。 -/
def inspectionRequired (completed : Bool) : Bool := completed

def archiveAndFilingRequired (completed accepted : Bool) : Bool :=
  completed && accepted

theorem failedAcceptanceTriggersOnlyInspection :
    inspectionRequired true = true ∧ archiveAndFilingRequired true false = false := by
  decide

example : archiveAndFilingRequired true true = true := by decide
example : archiveAndFilingRequired false false = false := by decide

/- 原文
第十四条　餐厨废弃物的收集、运输实行特许经营。
未取得特许经营权的单位和个人，不得从事餐厨废弃物的收集、运输活动。
-/

/- 餐厨废弃物收集和运输。未取得特许经营权的单位和个人不得从事收集或运输活动。 -/
def collectionOrTransportProhibited (hasConcession collects transports : Bool) : Bool :=
  !hasConcession && (collects || transports)

theorem singleActivityWithoutConcessionProhibited :
    collectionOrTransportProhibited false true false = true ∧
    collectionOrTransportProhibited false false true = true := by
  decide

example : collectionOrTransportProhibited true true true = false := by decide
example : collectionOrTransportProhibited false false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市餐厨废弃物管理条例»

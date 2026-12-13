import Std

/- 《蚌埠市城市生活垃圾管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2020-10-20，施行日 2020-10-20
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市生活垃圾管理条例»

/- 原文
第二十六条　生活垃圾收集、运输企业应当执行行业规范和操作规程，并遵守下列规定：
（一）配备符合生活垃圾分类要求的运输车辆，实行密闭方式运输，保持运输车辆完好、外观整洁；
（二）及时保洁、复位集中收集点生活垃圾分类收集容器，清理作业场地，保持周边环境卫生整洁；
（三）将生活垃圾分类运输至协议约定的转运设施或者处置场所；
（四）建立生活垃圾收集、运输台账，并报送属地城市管理行政执法部门。
-/

/- 收集运输台账。生活垃圾收集、运输企业应当建立台账并向属地城市管理行政执法部门报送。 -/
def meetsCollectionLedgerRequirement (keepsLedger submitsToLocalAuthority : Bool) : Bool :=
  keepsLedger && submitsToLocalAuthority

theorem ledgerWithoutLocalSubmissionFails (keepsLedger : Bool) :
    meetsCollectionLedgerRequirement keepsLedger false = false := by
  cases keepsLedger <;> rfl

example : meetsCollectionLedgerRequirement true true = true := by decide
example : meetsCollectionLedgerRequirement true false = false := by decide

/- 原文
第三十六条　任何单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为，接到投诉、举报的部门应当按照规定处理。
-/

/- 投诉举报渠道。单位和个人可以通过12345市长热线或者向有关部门投诉、举报违反生活垃圾管理规定的行为。 -/
def usesListedWasteComplaintChannel (usesHotline submitsToRelevantDepartment : Bool) : Bool :=
  usesHotline || submitsToRelevantDepartment

theorem hotlineSatisfiesListedChannel (submitsToRelevantDepartment : Bool) :
    usesListedWasteComplaintChannel true submitsToRelevantDepartment = true := rfl

example : usesListedWasteComplaintChannel false true = true := by decide
example : usesListedWasteComplaintChannel false false = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市城市生活垃圾管理条例»

import Std

/- 《滁州市扬尘污染防治条例》
滁州市人民代表大会常务委员会 · 索引公布日 2018-12-07，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市扬尘污染防治条例»

/- 原文
第十一条　建设项目监理单位应当按照有关的技术标准将扬尘污染防治纳入工程监理范围，对施工单位未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位以及有关监督管理部门。
-/

/- 建设项目监理单位防尘义务。监理单位须按技术标准将防尘纳入工程监理。施工未按实施方案执行时，须要求立即改正并及时报告建设单位及有关监督管理部门。 -/
def dustSupervision (coversDustPerStandards compliesWithPlan immediateCorrectionRequested
    timelyReportToOwner timelyReportToRegulator : Bool) : Bool :=
  coversDustPerStandards &&
    (compliesWithPlan ||
      (immediateCorrectionRequested && timelyReportToOwner && timelyReportToRegulator))

theorem requiresReportToRegulator :
    dustSupervision true false true true false = false := by decide

example : dustSupervision true false true true true = true := by decide
example : dustSupervision true true false false false = true := by decide
example : dustSupervision false true false false false = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市扬尘污染防治条例»

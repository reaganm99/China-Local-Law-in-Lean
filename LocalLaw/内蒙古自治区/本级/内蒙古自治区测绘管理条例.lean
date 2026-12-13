import Std

/- 《内蒙古自治区测绘管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-07-23，施行日 2020-07-23
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区测绘管理条例»

/- 原文
第十二条　旗县级以上人民政府测绘行政主管部门会同本级人民政府其他有关部门根据国家和上一级人民政府的基础测绘规划和本行政区域内的实际情况，组织编制本行政区域的基础测绘规划，报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施。
-/

/- 本行政区域基础测绘规划的实施前置手续。规划须报本级人民政府批准，并报上一级测绘行政主管部门备案后组织实施。 -/
def prerequisitesForPlanImplementation (approved filed : Bool) : Bool :=
  approved && filed

theorem filing_is_required_after_approval (filed : Bool) :
    prerequisitesForPlanImplementation true filed = filed := rfl

example : prerequisitesForPlanImplementation true true = true := rfl
example : prerequisitesForPlanImplementation true false = false := rfl
example : prerequisitesForPlanImplementation false true = false := rfl

/- 原文
第二十六条　测绘仪器设备必须经法定或者依法授权的测绘仪器计量检定机构检验合格后，方可投入使用。
-/

/- 测绘仪器设备投入使用前的检验。检验合格且检定机构为法定或依法授权的机构时，方满足投入使用的检验条件。 -/
def meetsInspectionRequirement (statutory authorized passed : Bool) : Bool :=
  (statutory || authorized) && passed

theorem passing_inspection_is_required (statutory authorized : Bool) :
    meetsInspectionRequirement statutory authorized false = false := by
  simp [meetsInspectionRequirement]

example : meetsInspectionRequirement false true true = true := rfl
example : meetsInspectionRequirement false false true = false := rfl
example : meetsInspectionRequirement true false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区测绘管理条例»

import Std

/- 《宁夏回族自治区统计管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2017-03-30，施行日 2017-03-30
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区统计管理条例»

/- 原文
第三条　  县级以上人民政府应当设立统计部门，主管本行政区域内的统计工作；乡（镇）人民政府和街道办事处应当配备统计人员，负责做好管辖范围内的统计工作。\
县级以上人民政府的其他工作部门，应当设置统计机构或者配备统计人员，并指定统计负责人，组织和协调本部门及所属单位的统计工作。\
企业事业组织应当设立统计机构或者配备专职、兼职统计人员，并指定统计负责人，负责做好本单位的统计工作。\
-/

/- 企业事业组织统计机构及人员配备。企业事业组织须设立统计机构或配备专职、兼职统计人员，并指定统计负责人。 -/
def enterpriseStatisticsStaffing (hasInstitution hasFullTimeStaff
    hasPartTimeStaff hasDesignatedLead : Bool) : Bool :=
  (hasInstitution || hasFullTimeStaff || hasPartTimeStaff) && hasDesignatedLead

theorem partTimeStaffWithDesignatedLead (institution fullTime : Bool) :
    enterpriseStatisticsStaffing institution fullTime true true = true := by
  simp [enterpriseStatisticsStaffing]

example : enterpriseStatisticsStaffing true false false true = true := by decide
example : enterpriseStatisticsStaffing true true true false = false := by decide

/- 原文
第二十二条　  违反本条例，擅自编制、公布和翻印县级以上行政区域基本统计资料、制发非法统计报表的或者不建立统计原始记录、原始凭证、统计台账的，由县级以上人民政府统计部门责令改正，属于国家工作人员的，对直接负责的主管人员和其他直接责任人员，依法给予处分。\
-/

/- 统计资料管理违法行为的纠正与处分。所列统计违法行为触发县级以上人民政府统计部门责令改正。属于国家工作人员的直接负责主管人员和其他直接责任人员依法受处分。 -/
def statisticsCorrectionRequired (unauthorizedCompilation unauthorizedPublication
    unauthorizedReprint illegalForms missingOriginalRecords missingOriginalVouchers
    missingStatisticsLedger : Bool) : Bool :=
  unauthorizedCompilation || unauthorizedPublication || unauthorizedReprint ||
    illegalForms || missingOriginalRecords || missingOriginalVouchers ||
    missingStatisticsLedger

def statisticsDisciplineRequired (violation stateEmployee responsibleSupervisor
    otherDirectlyResponsible : Bool) : Bool :=
  violation && stateEmployee && (responsibleSupervisor || otherDirectlyResponsible)

theorem disciplineRequiresStateEmployee (violation supervisor other : Bool) :
    statisticsDisciplineRequired violation false supervisor other = false := by
  simp [statisticsDisciplineRequired]

example : statisticsDisciplineRequired
    (statisticsCorrectionRequired false false false true false false false)
    true false true = true := by decide
example : statisticsDisciplineRequired
    (statisticsCorrectionRequired false false false false false false true)
    true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区统计管理条例»

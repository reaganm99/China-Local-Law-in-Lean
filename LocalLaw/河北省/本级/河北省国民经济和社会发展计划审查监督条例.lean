import Std

/- 《河北省国民经济和社会发展计划审查监督条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-09-23，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
-/

namespace LocalLaw.«河北省».«本级».«河北省国民经济和社会发展计划审查监督条例»

/- 原文
第三十五条　省人民政府发展改革、统计、工业和信息化、商务等有关部门应当将本部门产生的年度计划执行和经济运行情况月度、季度、年度分析报告及时报送省人民代表大会常务委员会财政经济工作机构。
-/

/- 分析报告报送周期。有关部门应及时向指定机构报送本部门产生的月度、季度和年度分析报告 -/
def timelyReporting (monthly quarterly annual : Bool) : Bool :=
  monthly && quarterly && annual

theorem reportingIff (monthly quarterly annual : Bool) :
    timelyReporting monthly quarterly annual = true ↔
    monthly = true ∧ quarterly = true ∧ annual = true := by
  simp [timelyReporting, Bool.and_eq_true, and_assoc]

example : timelyReporting true true true = true := by decide
example : timelyReporting true false true = false := by decide

/- 原文
第四十九条　计划经省人民代表大会批准后，出现下列情况的，省人民政府相关部门应当及时向省人民代表大会财政经济委员会报告：
（一）由上一级国家机关进行核算的计划指标数据的变更；
（二）因国家普查、统计核算方法调整触发对计划指标历史数据的追溯修订；
（三）因获得更完整基础资料对计划指标初步核算数据的修正；
（四）因落实中央要求或者对标衔接国家发展规划等，对年度计划或者发展规划进行修改；
（五）其他需要报告的情况。
-/

/- 批准后的报告触发。批准后的计划出现列举情形之一或者其他需报告情况时应及时向财政经济委员会报告 -/
def planReportRequired
    (approved higherLevelChange retrospective initialRevision policyChange other : Bool) : Bool :=
  approved && (higherLevelChange || retrospective || initialRevision || policyChange || other)

theorem higherLevelRevisionTriggersReport (retrospective initialRevision policyChange other : Bool) :
    planReportRequired true true retrospective initialRevision policyChange other = true := by
  simp [planReportRequired]

example : planReportRequired true false true false false false = true := by decide
example : planReportRequired false true true false false false = false := by decide
example : planReportRequired true false false false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省国民经济和社会发展计划审查监督条例»

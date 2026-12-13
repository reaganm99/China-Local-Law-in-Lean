import Std

/- 《山西省大气污染防治条例》
山西省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
-/

namespace LocalLaw.«山西省».«本级».«山西省大气污染防治条例»

/- 原文
第十四条　县级以上人民政府在控制重点大气污染物排放总量的前提下，按照有利于总量减少的原则，对重点大气污染物排放总量控制指标实行排污权交易。
-/

/- 排污权交易。县级以上政府在控制重点大气污染物排放总量的前提下，按有利于总量减少的原则实行总量指标交易 -/
def quotaTradingConditions (countyLevelOrAbove keyPollutantQuota totalControlled
    favorsReduction : Bool) : Bool :=
  countyLevelOrAbove && keyPollutantQuota && totalControlled && favorsReduction

theorem trade_requires_total_emission_control
    (countyLevelOrAbove keyPollutantQuota favorsReduction : Bool) :
    quotaTradingConditions countyLevelOrAbove keyPollutantQuota false favorsReduction =
      false := by
  simp [quotaTradingConditions]

example : quotaTradingConditions true true true true = true := by decide
example : quotaTradingConditions true true true false = false := by decide

/- 原文
第十八条　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈所在地设区的市人民政府或者县（市、区）人民政府主要负责人，约谈情况应当向社会公开。
（一）未完成国家和省确定的大气环境质量目标的；
（二）大气污染物排放量超过总量控制指标的；
（三）发生重大大气环境污染事故的；
（四）执行国家和省环境保护政策和工作部署不力，致使本地区大气环境问题突出的；
（五）未完成环境保护督查整改任务的。
有前款（一）（二）项情形之一的，还应当暂停审批该地区新增重点大气污染物排放总量的建设项目环境影响评价文件。
-/

/- 公开约谈和暂停审批。五类情形均触发公开约谈，其中目标未达或总量超标还触发指定环评文件暂停审批 -/
def pauseAddedEmissionAssessment (goalUnmet exceedsQuota : Bool) : Bool :=
  goalUnmet || exceedsQuota

def publicInterviewRequired (goalUnmet exceedsQuota majorAccident weakImplementation
    rectificationIncomplete : Bool) : Bool :=
  pauseAddedEmissionAssessment goalUnmet exceedsQuota ||
    majorAccident || weakImplementation || rectificationIncomplete

theorem approval_pause_implies_public_interview
    (goalUnmet exceedsQuota majorAccident weakImplementation rectificationIncomplete : Bool)
    (h : pauseAddedEmissionAssessment goalUnmet exceedsQuota = true) :
    publicInterviewRequired goalUnmet exceedsQuota majorAccident weakImplementation
      rectificationIncomplete = true := by
  simp [publicInterviewRequired, h]

example : publicInterviewRequired false false true false false = true := by decide
example : publicInterviewRequired false false false false false = false := by decide
example : pauseAddedEmissionAssessment false false = false := by decide
example : pauseAddedEmissionAssessment false true = true := by decide

end LocalLaw.«山西省».«本级».«山西省大气污染防治条例»

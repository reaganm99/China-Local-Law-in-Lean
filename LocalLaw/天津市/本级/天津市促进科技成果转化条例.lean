import Std

/- 《天津市促进科技成果转化条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
-/

namespace LocalLaw.«天津市».«本级».«天津市促进科技成果转化条例»

/- 原文
第二十五条　单位对在研究开发和科技成果转化项目中做出主要贡献的人员给予奖励的份额，应当不低于该项目奖励总额的百分之五十。
-/

/- 主要贡献人员奖励份额下限。同一项目以同一非负最小单位计量奖励，主要贡献人员份额至少为项目奖励总额的一半。 -/
def mainContributorShareMeetsMinimum (mainContributorReward totalProjectReward : Nat) : Bool :=
  decide (totalProjectReward ≤ 2 * mainContributorReward)

theorem exactHalfMeetsMinimum (reward : Nat) :
    mainContributorShareMeetsMinimum reward (2 * reward) = true := by
  simp [mainContributorShareMeetsMinimum]

example : mainContributorShareMeetsMinimum 51 101 = true := by decide
example : mainContributorShareMeetsMinimum 50 101 = false := by decide

/- 原文
第二十八条　利用财政资金设立的研究开发机构、高等院校应当按照有关规定，在每年第一季度末向其主管部门提交本单位上年度科技成果转化情况报告，说明本单位依法取得的科技成果数量、实施转化情况以及相关收入分配情况，该主管部门审核后按照要求报送市财政部门和市科学技术行政部门。
企业主体
-/

/- 上年度成果转化报告和转报。财政资金设立的研发机构、高校于一季度末向主管部门提交上年度报告，报告说明依法取得成果的数量、实施转化及收入分配。主管部门审核后向市财政和科技行政部门转报。 -/
inductive ReportingInstitution where
  | researchInstitution | higherEducation | other

def annualReportRequired (institution : ReportingInstitution) (publiclyEstablished : Bool) : Bool :=
  match institution with
  | .researchInstitution | .higherEducation => publiclyEstablished
  | .other => false

def annualReportFiled (atFirstQuarterEnd toSupervisor previousYear count conversion income : Bool) :
    Bool :=
  atFirstQuarterEnd && toSupervisor && previousYear && count && conversion && income

def annualReportForwarded (reviewed toFinance toScience : Bool) : Bool :=
  reviewed && toFinance && toScience

theorem bothDepartmentsRequired (reviewed toFinance : Bool) :
    annualReportForwarded reviewed toFinance false = false := by
  simp [annualReportForwarded]

theorem missingIncomeDistributionIncomplete (deadline recipient year count conversion : Bool) :
    annualReportFiled deadline recipient year count conversion false = false := by
  simp [annualReportFiled]

example : annualReportRequired .higherEducation true = true := rfl
example : annualReportRequired .researchInstitution false = false := rfl
example : annualReportFiled true true true true true true = true := rfl
example : annualReportFiled true true true true true false = false := rfl
example : annualReportForwarded true true true = true := rfl
example : annualReportForwarded true true false = false := rfl

end LocalLaw.«天津市».«本级».«天津市促进科技成果转化条例»

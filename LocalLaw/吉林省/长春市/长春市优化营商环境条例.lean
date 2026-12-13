import Std

/- 《长春市优化营商环境条例》
长春市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
-/

namespace LocalLaw.«吉林省».«长春市».«长春市优化营商环境条例»

/- 原文
第十二条　推进经营主体年度报告涉及社保、市场监管、税务等事项的“多报合一”改革。经营主体提交的年度报告涉及政府有关部门已有的信息，政府有关部门应当共享，经营主体无需重复提交。
-/

/- 经营主体年度报告涉及有关政府部门已有信息时的共享与重复提交。年度报告涉及部门已有信息的，有关部门共享该信息，经营主体无需重复提交。 -/
def annualReportReuseApplies (inAnnualReport alreadyHeldByDepartment : Bool) : Bool :=
  inAnnualReport && alreadyHeldByDepartment

theorem annualReportReuseRequiresBothConditions (inReport held : Bool) :
    annualReportReuseApplies inReport held = true ↔ inReport = true ∧ held = true := by
  cases inReport <;> cases held <;> simp [annualReportReuseApplies]

example : annualReportReuseApplies true true = true := rfl
example : annualReportReuseApplies true false = false := rfl
example : annualReportReuseApplies false true = false := rfl

/- 原文
第二十一条　市、县（市）区人民政府应当将所属部门及乡镇人民政府、街道办事处行使的行政职权及其依据、行使主体、运行流程和相应责任，以权责清单形式在政府网站等载体公布（涉密权责事项除外）。
-/

/- 行政权责清单的公开范围及涉密例外。市和县级相关政府对纳入范围的行政权责以清单形式公开，涉密事项除外。 -/
def publicResponsibilityListRequired (inCoveredScope confidential : Bool) : Bool :=
  inCoveredScope && !confidential

theorem confidentialItemsAreExemptFromPublicList (inScope : Bool) :
    publicResponsibilityListRequired inScope true = false := by
  cases inScope <;> rfl

example : publicResponsibilityListRequired true false = true := rfl
example : publicResponsibilityListRequired true true = false := rfl
example : publicResponsibilityListRequired false false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市优化营商环境条例»

import Std

/-
《北京市体育设施管理条例》 · 1999年10月28日通过，2019年11月27日修正
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
-/

namespace LocalLaw.«北京市».«体育设施管理»

/- 原文
第十条　新建、改建、扩建居住区的开发建设单位应当按照本市公共服务设施配套建设指标的规定配套建设体育设施。规划设计方案未达到规定指标的，规划和自然资源部门不发建设工程规划许可证，住房和城乡建设部门不发施工许可证。居住区配套体育设施应当与居住区住宅工程同时规划、同步建设、同期交付使用。
-/

/- 对新建、改建或扩建居住区的开发建设项目，只判定本条第二句的禁发条件。 -/
def planningPermitBarred (residentialProject meetsIndicator : Bool) : Bool :=
  residentialProject && !meetsIndicator

def constructionPermitBarred (residentialProject meetsIndicator : Bool) : Bool :=
  residentialProject && !meetsIndicator

theorem bothPermitsBarred :
    planningPermitBarred true false = true ∧
      constructionPermitBarred true false = true := by decide

example : planningPermitBarred true true = false := by decide
example : constructionPermitBarred false false = false := by decide

/- 原文
第十五条　公共体育设施和居住区配套体育设施必须对社会开放，开放时间每年不得少于三百天，每天不得少于八小时；受季节限制的公共体育设施的开放时间，由市体育部门另行规定。

公共体育设施管理者应当制定具体措施，优惠向儿童、学生、教师、老年人和残疾人开放。
-/

inductive FacilityKind where
  | publicFacility
  | residentialFacility
  | other

def ordinaryOpeningThresholdApplies (kind : FacilityKind) (seasonRestricted : Bool) : Bool :=
  match kind with
  | .publicFacility => !seasonRestricted
  | .residentialFacility => true
  | .other => false

/- 按实际开放日计算年开放天数。dailyMinimumHours 表示所有开放日中最短的开放时长。 -/
def meetsOrdinaryOpeningThreshold (annualDays dailyMinimumHours : Nat) : Prop :=
  300 ≤ annualDays ∧ 8 ≤ dailyMinimumHours

theorem daysAtEightHours (days : Nat) :
    meetsOrdinaryOpeningThreshold days 8 ↔ 300 ≤ days := by
  simp [meetsOrdinaryOpeningThreshold]

example : meetsOrdinaryOpeningThreshold 300 8 := ⟨by decide, by decide⟩
example : ¬ meetsOrdinaryOpeningThreshold 299 8 := by
  simp [meetsOrdinaryOpeningThreshold]
example : ¬ meetsOrdinaryOpeningThreshold 300 7 := by
  simp [meetsOrdinaryOpeningThreshold]
example : ordinaryOpeningThresholdApplies .publicFacility true = false := by decide
example : ordinaryOpeningThresholdApplies .residentialFacility true = true := by decide

/- 原文
第二十条　本市对体育设施实行注册登记制度，体育设施管理者应当按照规定到体育部门办理注册登记手续。

新建、改建、扩建的体育设施，体育设施管理者应当在主体工程验收合格之日起三十日内，到体育部门办理注册登记手续。
-/

/- 对新建、改建或扩建的设施，输入按照适用的期间计算规则得到的日数。 -/
def timelyRegistration (daysFromAcceptance : Nat) : Bool :=
  decide (daysFromAcceptance ≤ 30)

theorem registrationWithinThirtyDays (days : Nat) :
    timelyRegistration days = true ↔ days ≤ 30 := by
  simp [timelyRegistration]

example : timelyRegistration 30 = true := by decide
example : timelyRegistration 31 = false := by decide

end LocalLaw.«北京市».«体育设施管理»

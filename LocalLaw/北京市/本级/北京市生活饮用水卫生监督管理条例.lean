import Std

/-
《北京市生活饮用水卫生监督管理条例》 · 1997年4月16日通过，1997年7月1日起施行，2016年11月25日修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
-/

namespace LocalLaw.«北京市».«生活饮用水卫生监督管理»

/- 原文
第八条　供水设施的规划、设计和安装，应当符合卫生要求。

　　新建、扩建、改建供水设施工程的选址、设计审查和竣工验收，必须有卫生计生行政部门参加。
-/

-- 限于新建、扩建、改建供水设施工程。
-- 三个参数分别表示卫生计生行政部门是否参加相应环节。
@[reducible]
def departmentParticipated (siteSelection designReview finalAcceptance : Bool) : Prop :=
  siteSelection = true ∧ designReview = true ∧ finalAcceptance = true

theorem participationRequiresFinalAcceptance {siteSelection designReview finalAcceptance : Bool}
    (h : departmentParticipated siteSelection designReview finalAcceptance) :
    finalAcceptance = true :=
  h.2.2

example : departmentParticipated true true true := by decide
example : ¬ departmentParticipated true true false := by decide
example : ¬ departmentParticipated false true true := by decide
example : ¬ departmentParticipated true false true := by decide

end LocalLaw.«北京市».«生活饮用水卫生监督管理»

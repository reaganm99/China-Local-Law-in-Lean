import Std

/- 《辽宁省农作物种子管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省农作物种子管理条例»

/- 原文
第十七条　其他省、自治区、直辖市通过审定的主要农作物品种引种到本省同一适宜生态区的，引种者应当将引种的品种和区域报省农业农村主管部门备案，由省农业农村主管部门发布公告。
引种者对引种品种的真实性、适应性和安全性负责。
引种品种被原审定省份撤销审定的，应当停止在本省推广、销售，由省农业农村主管部门撤销引进品种备案，并发布公告。
-/

/- 引种品种备案的后续行政处理。原审定省份撤销引种品种审定时，省农业农村主管部门撤销备案并发布公告。 -/
def postWithdrawalActions (originalApprovalWithdrawn : Bool) : Bool × Bool :=
  if originalApprovalWithdrawn then (true, true) else (false, false)

theorem withdrawalRequiresBothActions (withdrawn : Bool) :
    postWithdrawalActions withdrawn = (true, true) ↔ withdrawn = true := by
  cases withdrawn <;> simp [postWithdrawalActions]

example : postWithdrawalActions true = (true, true) := rfl
example : postWithdrawalActions false = (false, false) := rfl

/- 原文
第二十四条　种子广告的内容应当符合有关法律、法规的规定，主要性状描述等应当与审定、引种备案、登记、认定的信息一致，不得作虚假或者误导性宣传。
-/

/- 种子广告内容审查。广告须符合法律法规，相关描述须和适用的官方信息一致，且不得虚假或误导。 -/
def advertisingContentComplies (lawful consistent falseClaim misleading : Bool) : Bool :=
  lawful && consistent && !falseClaim && !misleading

theorem misleadingAdvertisementFails (lawful consistent falseClaim : Bool) :
    advertisingContentComplies lawful consistent falseClaim true = false := by
  simp [advertisingContentComplies]

example : advertisingContentComplies true true false false = true := rfl
example : advertisingContentComplies true false false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省农作物种子管理条例»

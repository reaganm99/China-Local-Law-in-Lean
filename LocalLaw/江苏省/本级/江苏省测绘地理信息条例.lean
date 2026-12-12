import Std

/- 《江苏省测绘地理信息条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-01-24，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
-/

namespace LocalLaw.«江苏省».«本级».«江苏省测绘地理信息条例»

/- 原文
第二十六条　使用财政资金的测绘地理信息项目和涉及测绘地理信息的其他使用财政资金的项目，应当充分使用已有的适宜的测绘成果，不得重复测绘。
对前款所指项目，批准立项的有关部门应当在受理申请后五个工作日内书面征求同级测绘地理信息主管部门意见。测绘地理信息主管部门应当在五个工作日内提出书面意见。
-/

/- 财政资金项目立项征询。对使用财政资金且涉及测绘地理信息的项目，立项部门在受理后五个工作日内书面征询同级主管部门意见。 -/
def projectConsultationTimely
    (publiclyFunded involvesSurveying written sameLevel : Bool) (workdays : Nat) : Bool :=
  publiclyFunded && involvesSurveying && written && sameLevel && (workdays <= 5)

theorem projectConsultationLate (workdays : Nat) (h : 5 < workdays) :
    projectConsultationTimely true true true true workdays = false := by
  simp [projectConsultationTimely, Nat.not_le.mpr h]

example : projectConsultationTimely true true true true 5 = true := by decide
example : projectConsultationTimely true true true false 4 = false := by decide

/- 原文
第六十一条　违反本条例第四十九条第二款规定，承包单位将测绘地理信息项目违法分包的，由测绘地理信息主管部门责令改正，没收违法所得，可以并处分包项目金额千分之五以上千分之十以下罚款；对使用财政资金的测绘地理信息项目，相关部门可以暂停财政资金拨付。
-/

/- 违法分包并处罚款。违法分包可并处罚款，金额介于分包项目金额千分之五至千分之十，含两个端点。 -/
def subcontractFineInRange (illegalSubcontract : Bool) (projectAmount fine : Nat) : Bool :=
  illegalSubcontract && (5 * projectAmount <= 1000 * fine) &&
    (1000 * fine <= 10 * projectAmount)

theorem subcontractFineAboveMaximum (projectAmount fine : Nat)
    (h : 10 * projectAmount < 1000 * fine) :
    subcontractFineInRange true projectAmount fine = false := by
  simp [subcontractFineInRange, Nat.not_le.mpr h]

example : subcontractFineInRange true 1000 5 = true := by decide
example : subcontractFineInRange true 1000 11 = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省测绘地理信息条例»

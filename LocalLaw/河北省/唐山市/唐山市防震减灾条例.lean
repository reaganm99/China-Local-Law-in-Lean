import Std

/- 《唐山市防震减灾条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市防震减灾条例»

/- 原文
第二十七条　市、县（市、区）人民政府发展改革、自然资源和规划、住房城乡建设等负责项目审批的部门，对未确定或者不符合抗震设防要求的建设工程，不予办理相关手续。
市、县（市、区）人民政府住房城乡建设主管部门和其他有关监督管理部门应当对建设工程抗震设防要求执行情况予以监督检查。
-/

/- 第一款项目审批。抗震设防要求未确定或工程不符合要求，审批部门不予办理相关手续 -/
def refusalRequired (requirementsSet compliant : Bool) : Bool :=
  !requirementsSet || !compliant

theorem noncompliance_requires_refusal (requirementsSet : Bool) :
    refusalRequired requirementsSet false = true := by
  cases requirementsSet <;> rfl

example : refusalRequired false true = true := rfl
example : refusalRequired true true = false := rfl

/- 原文
第四十一条　公民参加合法的、有组织的地震应急救援工作或者协助维护社会秩序期间，其所在单位应当保障其工资待遇和福利不变，其所属的志愿者组织应当为其志愿行为提供合法有效的证明。
市、县（市、区）人民政府应当对在地震应急救援工作中伤亡的救援人员依法给予抚恤。
地震灾区的县（市、区）级人民政府应当对救援队和医疗队开展紧急救援活动予以支持和配合。
-/

/- 第一款所在单位的工资福利保障。公民在参加合法且有组织的地震应急救援工作或协助维护社会秩序期间，由所在单位保障工资待遇和福利不变 -/
def employmentProtection (duringParticipation lawfulRescue organizedRescue aidsOrder : Bool) : Bool :=
  duringParticipation && ((lawfulRescue && organizedRescue) || aidsOrder)

theorem lawful_unorganized_rescue_alone (duringParticipation : Bool) :
    employmentProtection duringParticipation true false false = false := by
  cases duringParticipation <;> rfl

example : employmentProtection true true true false = true := rfl
example : employmentProtection true false false true = true := rfl
example : employmentProtection false true true false = false := rfl

end LocalLaw.«河北省».«唐山市».«唐山市防震减灾条例»

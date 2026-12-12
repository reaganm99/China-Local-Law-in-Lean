import Std

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法»

/- 原文
第十条　防沙治沙规划应当明确防沙治沙的依据、目标任务、总体布局、主要内容和保障措施等，并与国土空间规划、水资源规划和生态环境保护规划相衔接；涉及水资源开发利用的，应当进行规划水资源论证。
编制防沙治沙规划应当征求社会公众和利益相关者的意见。
-/

/- 防沙治沙规划编制。应衔接三类规划并征求公众和利益相关者意见，涉及水资源开发利用时须有规划水资源论证 -/
def planningConditions (spatial water ecological publicConsulted stakeholders developsWater assessed : Bool) :
    Bool :=
  spatial && water && ecological && publicConsulted && stakeholders && (!developsWater || assessed)

theorem waterDevelopmentRequiresAssessment (spatial water ecological publicConsulted stakeholders assessed : Bool)
    (compliant :
      planningConditions spatial water ecological publicConsulted stakeholders true assessed = true) :
    assessed = true := by
  cases assessed <;> simp_all [planningConditions]

example : planningConditions true true true true true false false = true := by decide
example : planningConditions true true true true true true false = false := by decide

/- 原文
第三十四条　防沙治沙活动实行下列优惠措施：
（一）防沙治沙造林用水，执行国家和自治区有关用水优惠规定；
（二）治沙造林、育苗、种草用电，执行农业排灌用电价格；
（三）使用已经沙化的国有土地从事治沙活动，经县级以上人民政府批准可以享有不超过七十年的土地使用权，但应当按约定完成治理目标；
（四）单位和个人投资进行防沙治沙的，根据有关规定享受税收优惠政策。
-/

/- 第三项国有沙化土地的治沙用地权。经县级以上政府批准可以享有不超过七十年的用地权，并须按约定完成治理目标 -/
def landUseMeetsConditions (countyOrHigherApproved goalsFulfilled : Bool) (years : Nat) : Bool :=
  countyOrHigherApproved && goalsFulfilled && decide (years ≤ 70)

theorem landUseTermLimit (approved fulfilled : Bool) (years : Nat)
    (overLimit : 70 < years) : landUseMeetsConditions approved fulfilled years = false := by
  have outside : ¬ years ≤ 70 := Nat.not_le_of_gt overLimit
  simp [landUseMeetsConditions, outside]

example : landUseMeetsConditions true true 70 = true := by decide
example : landUseMeetsConditions true true 71 = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法»

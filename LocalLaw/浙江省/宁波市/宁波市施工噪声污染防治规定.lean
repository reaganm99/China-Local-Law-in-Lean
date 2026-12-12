import Std

/- 《宁波市施工噪声污染防治规定》
宁波市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市施工噪声污染防治规定»

/- 原文
第四条　在噪声敏感建筑物集中区域施工作业，应当优先使用低噪声施工工艺和设备，禁止在二十二时至次日六时进行产生噪声的建筑施工作业，但是有下列情形之一的除外：
（一）抢修、抢险施工作业的；
（二）因生产工艺要求必须连续施工作业的；
（三）国家、省、市重大项目以及法律、法规规定的其他因特殊需要必须连续施工作业的。
噪声敏感建筑物集中区域，是指以用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等的建筑物为主的区域。具体范围由区（县、市）人民政府依法划定，并向社会公布。
-/

/- 第一款夜间禁止与例外。集中区域内，二十二时起至次日六时前原则上禁止产生噪声的建筑施工，但抢修抢险、工艺要求必须连续施工及有特殊需要必须连续施工的法定项目除外 -/
def nightConstructionBan (hour : Fin 24)
    (sensitiveArea noisyBuildingWork emergency processContinuity specialContinuity : Bool) : Bool :=
  sensitiveArea && noisyBuildingWork && decide (22 ≤ hour.val ∨ hour.val < 6) &&
    !(emergency || processContinuity || specialContinuity)

theorem specialContinuousProjectExemptsBan (hour : Fin 24) :
    nightConstructionBan hour true true false false true = false := by
  unfold nightConstructionBan
  simp

example : nightConstructionBan 22 true true false false false = true := by decide
example : nightConstructionBan 5 true true false false false = true := by decide
example : nightConstructionBan 6 true true false false false = false := by decide
example : nightConstructionBan 23 true true true false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市施工噪声污染防治规定»

import Std

/- 《烟台市文明行为促进条例》
烟台市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市文明行为促进条例»

/- 原文
第十九条　文明旅游，并遵守以下规范：
（一）尊重当地风俗习惯、文化传统和宗教信仰；
（二）爱护旅游资源，爱护文物、古迹，不随意刻划、涂抹，不攀爬、触摸文物，拍照摄像遵守规定；
（三）在英雄烈士纪念设施保护范围内，不得从事有损纪念英雄烈士环境和氛围的活动；
（四）服从景区景点管理，爱护景区景点公共设施；
（五）海滨旅游不拾捡、带离球石，不使用非专用食物投喂海鸟、海豹等野生动物。
-/

/- 海滨旅游行为。不得拾捡或带离球石，不得使用非专用食物投喂野生动物 -/
def meetsCoastalTourismRules (pickedPebbles removedPebbles fedNonSpecialFood : Bool) : Bool :=
  !pickedPebbles && !removedPebbles && !fedNonSpecialFood

theorem pickingPebblesFails : meetsCoastalTourismRules true false false = false := rfl

example : meetsCoastalTourismRules false false false = true := rfl
example : meetsCoastalTourismRules false false true = false := rfl

/- 原文
第四十二条　违反本条例第十七条第四项规定，在城市规划区范围内，携犬出户不束犬链（绳）的，由公安机关责令改正，处五十元以上二百元以下的罚款；不及时清除排泄物的，由城市管理部门责令改正，处五十元以上二百元以下的罚款。
-/

/- 城市规划区内携犬出户不束犬绳的罚款幅度。城市规划区内携犬出户未束犬绳时，罚款幅度为五十至二百元，含端点 -/
def leashFineInRange (inPlanningZone tookDogOut leashed : Bool) (yuan : Nat) : Bool :=
  inPlanningZone && tookDogOut && !leashed && decide (50 ≤ yuan ∧ yuan ≤ 200)

theorem unleashedDogFineIncludesUpperBound :
    leashFineInRange true true false 200 = true := by decide

example : leashFineInRange true true false 50 = true := by decide
example : leashFineInRange true true false 201 = false := by decide
example : leashFineInRange false true false 50 = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市文明行为促进条例»

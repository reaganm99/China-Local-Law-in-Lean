import Std

/- 《唐山市养犬管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例»

/- 原文
第四条　本市养犬实行分区管理。市、县（市、区）、建制镇人民政府所在地的城区以及实行城市化管理的区域为重点管理区，其他区域为一般管理区。一般管理区内人口聚集的特殊区域可以按照重点管理区进行管理。
实行养犬重点管理的具体区域范围，由县级公安机关、镇（乡）人民政府向社会公布。
-/

/- 养犬分区管理。政府所在地的城区或实行城市化管理的区域属于重点管理区；一般管理区内人口聚集的特殊区域可以按重点管理区管理 -/
def isKeyDogManagementArea (urbanSeat urbanizedManagement : Bool) : Bool :=
  urbanSeat || urbanizedManagement

def mayApplyKeyDogManagement (urbanSeat urbanizedManagement crowdedSpecialArea : Bool) : Bool :=
  isKeyDogManagementArea urbanSeat urbanizedManagement || crowdedSpecialArea

theorem crowdedSpecialAreaAllowsKeyManagement :
    isKeyDogManagementArea false false = false ∧
      mayApplyKeyDogManagement false false true = true := by decide

example : isKeyDogManagementArea false true = true := by decide
example : mayApplyKeyDogManagement false false true = true := by decide
example : mayApplyKeyDogManagement false false false = false := by decide

/- 原文
第三十四条　因养犬干扰他人正常生活发生纠纷的，当事人可以自行协商解决或者向基层调解组织申请调解，也可以依法向人民法院提起民事诉讼，请求停止侵害、排除妨碍、消除影响或者赔偿损失。
-/

/- 养犬纠纷的处理途径。因养犬干扰他人正常生活发生纠纷的，当事人可自行协商、向基层调解组织申请调解或依法起诉 -/
inductive DogDisputeRoute where
  | negotiation
  | grassrootsMediation
  | lawfulCivilSuit

def mayUseDogDisputeRoute (dogDisturbance causedDispute : Bool) :
    DogDisputeRoute → Bool
  | .negotiation | .grassrootsMediation | .lawfulCivilSuit =>
    dogDisturbance && causedDispute

theorem civilSuitDoesNotRequireMediation (dogDisturbance causedDispute : Bool) :
    mayUseDogDisputeRoute dogDisturbance causedDispute .lawfulCivilSuit =
      (dogDisturbance && causedDispute) := rfl

example : mayUseDogDisputeRoute true true .grassrootsMediation = true := by decide
example : mayUseDogDisputeRoute true false .lawfulCivilSuit = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市养犬管理条例»

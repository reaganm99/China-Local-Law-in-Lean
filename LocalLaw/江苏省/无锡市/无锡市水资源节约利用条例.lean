import Std

/- 《无锡市水资源节约利用条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-10-20，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市水资源节约利用条例»

/- 原文
第二十四条　规划用地面积二万平方米以上的新建建筑物，应当配套建设雨水净化、渗透和收集利用系统。
达到规定规划建筑面积的新建宾馆、饭店、学校、住宅区以及其他民用建筑，应当建设再生水或者雨水利用设施。
-/

/- 新建建筑及新建民用建筑。二万平方米用地门槛与规定建筑面积门槛各自触发相应配套义务。 -/
def rainwaterDuties (newBuilding civil meetsFloorThreshold : Bool) (siteArea : Nat) : Bool × Bool :=
  (newBuilding && decide (20000 ≤ siteArea), newBuilding && civil && meetsFloorThreshold)

theorem bothRainwaterDutiesAtThresholds (siteArea : Nat) (h : 20000 ≤ siteArea) :
    rainwaterDuties true true true siteArea = (true, true) := by
  simp [rainwaterDuties, h]

example : rainwaterDuties true true true 20000 = (true, true) := by decide
example : rainwaterDuties true true true 19999 = (false, true) := by decide
example : rainwaterDuties true false true 20000 = (true, false) := by decide

/- 原文
第二十五条　游泳池、水上娱乐设施以及达到规定日用水量的洗车、绿地用水项目，应当配套建设水循环或者雨水利用设施。
-/

/- 游泳池、水上娱乐设施以及洗车、绿地用水项目。游泳池和水上娱乐设施须配套建设水循环或雨水利用设施，洗车和绿地用水项目达到规定日用水量时也适用。 -/
inductive WaterProject where
  | pool | waterAmusement | carWash | greenSpace | other

def requiresReuseFacility (project : WaterProject) (dailyUse threshold : Nat) : Bool :=
  match project with
  | .pool | .waterAmusement => true
  | .carWash | .greenSpace => decide (threshold ≤ dailyUse)
  | .other => false

theorem qualifyingCarWashRequiresReuseFacility (dailyUse threshold : Nat)
    (h : threshold ≤ dailyUse) : requiresReuseFacility .carWash dailyUse threshold = true := by
  simp [requiresReuseFacility, h]

example : requiresReuseFacility .pool 1 10 = true := by decide
example : requiresReuseFacility .greenSpace 9 10 = false := by decide
example : requiresReuseFacility .greenSpace 10 10 = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市水资源节约利用条例»

import Std

/- 《河北雄安新区轨道快线运营安全条例》
河北省人民代表大会常务委员会 · 索引公布日 2026-05-28，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
-/

namespace LocalLaw.«河北省».«本级».«河北雄安新区轨道快线运营安全条例»

/- 原文
第十三条　轨道快线路堤坡脚、路堑坡顶或者桥梁外侧起向外各二百米范围内禁止新开采地下水，现有取水井由当地人民政府妥善处置。
-/

/- 第一句新开采地下水的禁止范围。自所列法定基准向外二百米范围内，禁止新开采地下水。 -/
def newExtractionBar (fromListedBaseline newExtraction : Bool) (meters : Nat) : Bool :=
  fromListedBaseline && newExtraction && decide (meters ≤ 200)

theorem newExtractionBarRequiresNewWork (baseline : Bool) (meters : Nat) :
    newExtractionBar baseline false meters = false := by
  simp [newExtractionBar]

example : newExtractionBar true true 200 = true := by decide
example : newExtractionBar true true 201 = false := by decide

/- 原文
第二十一条　运营单位应当对轨道快线从业人员进行运营安全教育和培训，保证其具备必要的运营安全知识，熟悉安全生产管理制度和操作规程，掌握和运用本岗位安全操作及应急处置技能。
轨道快线列车驾驶、行车调度、行车值班、信号、通信、车辆检修等重点岗位的工作人员应当具备与岗位相适应的能力条件。
列车驾驶员除符合前款条件外，还应当按照国家有关规定取得相应职业准入资格。
-/

/- 第二、三款列车驾驶员职业准入。驾驶员应当同时具备岗位相适应的能力条件及相应职业准入资格。 -/
def driverEntryRequirements (roleAbility qualification : Bool) : Bool :=
  roleAbility && qualification

theorem driverRequiresQualification (ability : Bool) :
    driverEntryRequirements ability false = false := by
  simp [driverEntryRequirements]

example : driverEntryRequirements true true = true := by decide
example : driverEntryRequirements true false = false := by decide

end LocalLaw.«河北省».«本级».«河北雄安新区轨道快线运营安全条例»

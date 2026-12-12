import Std

/- 《徐州市建筑装饰装修条例》
徐州市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市建筑装饰装修条例»

/- 原文
第九条　城市建成区内主次道路两侧和重要区域的建（构）筑物外立面装饰装修，其色彩应当符合城市建筑色彩规划和城市建筑色彩控制技术导则，遵守城市建筑色彩管理的相关规定。
-/

/- 城市建成区沿路和重要区域的外立面装修。受条文约束的外立面色彩须同时符合规划、技术导则及管理规定 -/
def article9ColorConditions (builtUp roadside important facade : Bool)
    (plan guide regulations : Bool) : Bool :=
  !(builtUp && (roadside || important) && facade) || (plan && guide && regulations)

theorem facadeColorRequiresAllThree (roadside important plan guide regulations : Bool)
    (covered : (roadside || important) = true)
    (conditions : article9ColorConditions true roadside important true plan guide regulations = true) :
    (plan && guide && regulations) = true := by
  simpa [article9ColorConditions, covered] using conditions

example : article9ColorConditions true false true true true true true = true := by decide
example : article9ColorConditions true true false true true false true = false := by decide

/- 原文
第二十二条　公共建筑装饰装修工程竣工验收前，装修人应当委托具有相应资质的检测机构对室内环境质量进行检测，未经检测或者检测不合格的，不得投入使用。
-/

/- 公共建筑装饰装修工程。在竣工验收前委托具备相应资质的机构检测室内环境质量，未经检测或不合格禁止投入使用 -/
def article22TestingDutyMet (entrustedBeforeAcceptance qualified tested : Bool) : Bool :=
  entrustedBeforeAcceptance && qualified && tested

def article22UseGate (tested passed : Bool) : Bool :=
  tested && passed

theorem useGateRequiresTestingAndPassing (tested passed : Bool)
    (gate : article22UseGate tested passed = true) :
    tested = true ∧ passed = true := by
  simpa [article22UseGate] using gate

example : article22TestingDutyMet true true true = true ∧ article22UseGate true true = true := by decide
example : article22UseGate false true = false ∧ article22UseGate true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市建筑装饰装修条例»

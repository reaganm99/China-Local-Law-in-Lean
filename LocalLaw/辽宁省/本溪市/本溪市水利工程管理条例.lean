import Std

/- 《本溪市水利工程管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2026-04-11，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市水利工程管理条例»

/- 原文
第十条　水利工程建设项目应当依法实行项目法人责任制度、招标投标制度、建设监理制度、合同管理制度、工程质量终身负责制度以及其他依法应当实行的制度。
-/

/- 水利工程建设项目。依法实施五项列举制度及其他适用制度。 -/
def projectSystems (legalPerson bidding supervision contract lifetime otherApplicableSystemsImplemented : Bool) : Bool :=
  legalPerson && bidding && supervision && contract && lifetime && otherApplicableSystemsImplemented

theorem missingLifetimeResponsibility (legalPerson bidding supervision contract other : Bool) :
    projectSystems legalPerson bidding supervision contract false other = false := by
  simp [projectSystems]

example : projectSystems true true true true true true = true := by decide
example : projectSystems true true true true true false = false := by decide

/- 原文
第十八条　在水利工程保护范围内，禁止从事影响工程运行和危害工程安全的爆破、打井、采石、取土、挖砂、开矿、堆积大宗物料等活动。
-/

/- 水利工程保护范围。活动已被认定影响工程运行和危害工程安全时，在保护范围内禁止从事。 -/
def prohibitedWaterProjectActivity (inProtectionRange affectsOperationAndEndangersSafety : Bool) : Bool :=
  inProtectionRange && affectsOperationAndEndangersSafety

theorem outsideProtectionRange (harmful : Bool) :
    prohibitedWaterProjectActivity false harmful = false := by
  rfl

example : prohibitedWaterProjectActivity true true = true := by decide
example : prohibitedWaterProjectActivity true false = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市水利工程管理条例»

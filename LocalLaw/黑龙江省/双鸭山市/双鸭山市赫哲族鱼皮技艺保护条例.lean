import Std

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2025-09-26，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市赫哲族鱼皮技艺保护条例»

/- 原文
第十三条　在传承原有技艺基础上，鼓励、支持利用赫哲族鱼皮技艺资源开发符合市场需求的新制品和产业运作新模式，创作以赫哲族鱼皮技艺文化为主题的书籍、图册、影视等文艺作品。
-/

/- 传承基础上的产业开发和主题文艺创作。以传承原有技艺为基础。产业开发须利用该技艺资源并面向市场需求，涉及新制品或产业运作新模式。文艺创作以该技艺文化为主题，作品形式不限于书籍、图册和影视。 -/
inductive Article13Activity where
  | newProduct (usesCraftResources meetsMarketDemand : Bool)
  | newBusinessModel (usesCraftResources meetsMarketDemand : Bool)
  | artisticCreation (craftCultureTheme : Bool)

def article13Encouraged (buildsOnTradition : Bool) (activity : Article13Activity) : Bool :=
  buildsOnTradition &&
    match activity with
    | .newProduct usesResources meetsDemand => usesResources && meetsDemand
    | .newBusinessModel usesResources meetsDemand => usesResources && meetsDemand
    | .artisticCreation craftCultureTheme => craftCultureTheme

theorem qualifying_development_is_encouraged :
    article13Encouraged true (.newProduct true true) = true ∧
    article13Encouraged true (.newBusinessModel true true) = true := by decide

example : article13Encouraged true (.artisticCreation true) = true := by decide
example : article13Encouraged true (.newProduct true false) = false := by decide
example : article13Encouraged false (.artisticCreation true) = false := by decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市赫哲族鱼皮技艺保护条例»

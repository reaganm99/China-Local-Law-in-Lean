import Std

/- 《西安市城市绿化条例》
西安市人民代表大会常务委员会 · 索引公布日 2025-12-16，施行日 2025-12-16
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
-/

namespace LocalLaw.«陕西省».«西安市».«西安市城市绿化条例»

/- 原文
第七条　鼓励和支持绿化科学技术的研究开发和转化应用，选育、引进适应本市自然条件、节水耐旱及兼顾冬季绿化美化效果的新优植物品种，推广生物防治病虫害技术，增强城市绿化的科学性和观赏性。
-/

/- 绿化科学技术研究开发和转化应用。对绿化科学技术的研究开发与转化应用予以鼓励和支持。 -/
inductive TechnologyActivity where
  | researchDevelopment
  | conversionApplication
  | unrelated

def encouragedAndSupported (urbanGreeningTechnology : Bool) (activity : TechnologyActivity) : Bool :=
  urbanGreeningTechnology && match activity with
    | .researchDevelopment | .conversionApplication => true
    | .unrelated => false

theorem greenTechnologyApplicationCovered :
    encouragedAndSupported true .conversionApplication = true := rfl

example : encouragedAndSupported true .researchDevelopment = true := rfl
example : encouragedAndSupported false .conversionApplication = false := rfl

end LocalLaw.«陕西省».«西安市».«西安市城市绿化条例»

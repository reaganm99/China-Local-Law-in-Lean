import Std

/- 《葫芦岛市生活垃圾分类管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-08-19
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市生活垃圾分类管理条例»

/- 原文
第二十一条　产生生活垃圾的单位、家庭和个人应当依法履行下列生活垃圾源头减量和分类投放义务，承担生活垃圾产生者责任。任何单位和个人都应当在指定的地点分类投放生活垃圾，禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾：
（一）可回收物应当交售给再生资源回收经营者，或者投放至可回收物收集容器或者回收设施；
（二）居民家庭生活中产生的厨余垃圾沥干水分后投放至厨余垃圾收集容器；餐饮经营者、单位食堂等产生的厨余垃圾交给具备资质单位收集，或者进行渣水分离、油水分离后投放至厨余垃圾收集容器；
（三）有害垃圾应当投放至有害垃圾收集容器，或者交给专业回收经营者；
（四）其他垃圾应当投放至其他垃圾收集容器。
-/

/- 第一项与指定地点要求。可回收物可交售给再生资源回收经营者，也可投放至指定地点的可回收物收集容器或回收设施 -/
def recyclablesComply (soldToRecycler designatedSite recyclableContainer recoveryFacility : Bool) : Bool :=
  soldToRecycler || (designatedSite && (recyclableContainer || recoveryFacility))

theorem designatedContainerSuffices (soldToRecycler recoveryFacility : Bool) :
    recyclablesComply soldToRecycler true true recoveryFacility = true := by
  simp [recyclablesComply]

example : recyclablesComply false true false true = true := by decide
example : recyclablesComply false false true true = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市生活垃圾分类管理条例»


/- 《葫芦岛市生活垃圾分类管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2026-08-19，施行日 2026-08-19
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市生活垃圾分类管理条例».Extra4

/- 原文
第四条　本市生活垃圾按照可回收物、厨余垃圾、有害垃圾、其他垃圾标准分类。
-/

/- 本市生活垃圾分类标准。分类标签须为可回收物、厨余垃圾、有害垃圾、其他垃圾四类之一。 -/
inductive WasteLabel where
  | recyclable | kitchen | hazardous | otherWaste | unspecified
  deriving DecidableEq

def articleFourLabels : List WasteLabel :=
  [.recyclable, .kitchen, .hazardous, .otherWaste]

def classificationAccepted : WasteLabel → Bool
  | .unspecified => false
  | _ => true

theorem classification_matches_article_four (label : WasteLabel) :
    classificationAccepted label = true ↔ label ∈ articleFourLabels := by
  cases label <;> decide

example : classificationAccepted .hazardous = true := rfl
example : classificationAccepted .unspecified = false := rfl

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市生活垃圾分类管理条例».Extra4

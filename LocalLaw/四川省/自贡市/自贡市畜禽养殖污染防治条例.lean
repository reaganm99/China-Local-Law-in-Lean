import Std

/- 《自贡市畜禽养殖污染防治条例》
自贡市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市畜禽养殖污染防治条例»

/- 原文
第十六条　畜禽、畜禽产品的运载工具、垫料、包装物、容器等应当符合法律法规有关规定的畜禽防疫要求。
对染疫畜禽及其排泄物、染疫畜禽产品，病死或者死因不明的畜禽尸体，运载工具中的畜禽排泄物以及垫料、包装物、容器等被污染物，应当按照法律法规有关规定处理，不得随意处置。
-/

/- 第一款列明的物品范围。用于运载畜禽或畜禽产品的运载工具、垫料、包装物和容器属于本款明确列举的防疫要求适用对象。 -/
inductive Cargo where
  | livestock
  | livestockProducts
  | other

inductive ListedTransportItem where
  | vehicle
  | bedding
  | packaging
  | container

def withinListedPreventionScope : Cargo → ListedTransportItem → Bool
  | .livestock, _ => true
  | .livestockProducts, _ => true
  | .other, _ => false

theorem livestockProductTransportItemsCovered (item : ListedTransportItem) :
    withinListedPreventionScope .livestockProducts item = true := by
  rfl

example : withinListedPreventionScope .livestock .bedding = true := by rfl
example : withinListedPreventionScope .other .container = false := by rfl

end LocalLaw.«四川省».«自贡市».«自贡市畜禽养殖污染防治条例»

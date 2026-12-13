import Std

/- 《厦门老字号保护发展办法》
厦门市人民代表大会常务委员会 · 索引公布日 2016-12-06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
-/

namespace LocalLaw.«福建省».«厦门市».«厦门老字号保护发展办法»

/- 原文
第二十三条　商务主管部门以及有关行政部门、新闻媒体加强对厦门老字号的宣传，营造保护和发展厦门老字号的良好氛围。[市]{.smallcaps}城乡规划主管部门[编制户外广告设施设置规划时，]{.smallcaps}应当对宣传推广厦门老字号予以适当安排。
-/

/- 厦门老字号宣传与户外广告设施规划。商务主管部门、有关行政部门和新闻媒体加强宣传。市城乡规划主管部门编制户外广告设施设置规划时应适当安排宣传推广。 -/
def article23Complies (commerce otherAuthorities media cityPlanning
    adequateArrangement : Bool) : Bool :=
  commerce && otherAuthorities && media && (!cityPlanning || adequateArrangement)

theorem planningWithoutPromotionDoesNotComply :
    article23Complies true true true true false = false := by decide

example : article23Complies true true true true true = true := by decide
example : article23Complies true true false false true = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门老字号保护发展办法»

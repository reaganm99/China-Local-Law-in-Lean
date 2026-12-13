import Std

/- 《武汉市非物质文化遗产保护条例》
武汉市人民代表大会常务委员会 · 索引公布日 2016-08-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市非物质文化遗产保护条例»

/- 原文
第三条　非物质文化遗产保护工作坚持政府主导、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
-/

/- 非物质文化遗产保护工作原则及方针。同时核对政府主导、社会参与和四项保护方针。 -/
def heritagePolicy (government publicParticipation preservation rescue reasonableUse
    transmissionAndDevelopment : Bool) : Bool :=
  government && publicParticipation && preservation && rescue && reasonableUse &&
    transmissionAndDevelopment

theorem heritagePolicyRequiresPublicParticipation (government preservation rescue use transmission : Bool) :
    heritagePolicy government false preservation rescue use transmission = false := by
  simp [heritagePolicy]

example : heritagePolicy true true true true true true = true := by decide
example : heritagePolicy true true true false true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市非物质文化遗产保护条例»

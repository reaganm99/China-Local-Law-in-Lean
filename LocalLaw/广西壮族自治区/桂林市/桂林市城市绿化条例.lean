import Std

/- 《桂林市城市绿化条例》
桂林市人民代表大会常务委员会 · 索引公布日 2021-04-12，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
-/

namespace LocalLaw.«广西壮族自治区».«桂林市».«桂林市城市绿化条例»

/- 原文
第七条　鼓励和加强城市绿化的科研创新，推广先进技术，开展引种驯化、选种育苗、栽培管理、石山复绿、植物多样性、区域性物种保护与开发、植物病虫害防治等方面的研究，提高城市绿化的科学技术和艺术水平。
-/

/- 城市绿化科研与技术推广。将科研创新和先进技术推广建模为条文所列促进方向。 -/
inductive GreeningInitiative where
  | researchInnovation
  | advancedTechnologyPromotion
  | parkingFeeCollection

def encouragedGreeningInitiative : GreeningInitiative → Bool
  | .researchInnovation | .advancedTechnologyPromotion => true
  | .parkingFeeCollection => false

theorem researchAndTechnologyAreEncouraged :
    (encouragedGreeningInitiative .researchInnovation &&
     encouragedGreeningInitiative .advancedTechnologyPromotion) = true := by decide

example : encouragedGreeningInitiative .researchInnovation = true := by decide
example : encouragedGreeningInitiative .parkingFeeCollection = false := by decide

end LocalLaw.«广西壮族自治区».«桂林市».«桂林市城市绿化条例»

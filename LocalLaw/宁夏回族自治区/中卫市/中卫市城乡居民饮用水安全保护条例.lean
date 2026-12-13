import Std

/- 《中卫市城乡居民饮用水安全保护条例》
中卫市人民代表大会常务委员会 · 索引公布日 2024-09-29，施行日 2024-09-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市城乡居民饮用水安全保护条例»

/- 原文
第十七条　城乡饮用水工程竣工后，应当按照国家和自治区有关规定验收，供水工程未经验收或者验收不合格的，不得投入使用。
-/

/- 供水工程投入使用前的验收条件。验收状态分为未验收、验收不合格以及验收合格。前两类状态下禁止投入使用。 -/
inductive WaterSupplyAcceptance where
  | uninspected
  | rejected
  | accepted

def meetsWaterSupplyUseAcceptance : WaterSupplyAcceptance → Bool
  | .uninspected => false
  | .rejected => false
  | .accepted => true

theorem unacceptedProjectFailsUseCondition :
    meetsWaterSupplyUseAcceptance .uninspected = false ∧
    meetsWaterSupplyUseAcceptance .rejected = false := by
  exact ⟨rfl, rfl⟩

example : meetsWaterSupplyUseAcceptance .accepted = true := by decide
example : meetsWaterSupplyUseAcceptance .uninspected = false := by decide
example : meetsWaterSupplyUseAcceptance .rejected = false := by decide

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市城乡居民饮用水安全保护条例»

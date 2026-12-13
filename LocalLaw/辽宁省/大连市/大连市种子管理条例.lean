import Std

/- 《大连市种子管理条例》
大连市人民代表大会常务委员会 · 国家库快照版本 2c90e5ba6a291d8f016b22c59b551a5c
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市种子管理条例»

/- 原文
第二十二条　种子经营者因种子质量问题给种子使用者造成损失的，应当予以赔偿。赔偿额包括售种价款和因种子质量原因造成的损失部分。
经营者赔偿后，有权向为其提供种子的单位和个人追偿
-/

/- 第一款赔偿责任。因种子质量问题导致使用者损失时，经营者应予赔偿 -/
def CompensationRequired (qualityProblem resultingUserLoss : Prop) : Prop :=
  qualityProblem ∧ resultingUserLoss

theorem compensationOnQualityLoss (qualityProblem resultingUserLoss : Prop)
    (quality : qualityProblem) :
    CompensationRequired qualityProblem resultingUserLoss ↔ resultingUserLoss :=
  ⟨fun h => h.2, fun loss => ⟨quality, loss⟩⟩

example : CompensationRequired True True := ⟨trivial, trivial⟩
example : ¬ CompensationRequired True False := fun h => h.2

end LocalLaw.«辽宁省».«大连市».«大连市种子管理条例»

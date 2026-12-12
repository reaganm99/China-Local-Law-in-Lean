import Std

/-
《抚顺市噪声污染防治条例》 · 2024年12月13日公布，2025年3月1日施行
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
-/

namespace LocalLaw.«辽宁省».«抚顺市».«噪声污染防治»

/- 原文 · 第二十二条（全条）
第二十二条　禁止在噪声敏感建筑物集中区域从事采用机械方式切割、加工金属、石材、木材等产生噪声严重干扰他人正常生活、工作和学习的经营活动。
-/

/- 输入已经认定为条文所列机械切割、加工的经营活动。
是否位于集中区域、噪声是否严重干扰他人，由事实认定提供。 -/
def prohibited (inSensitiveArea seriouslyDisruptiveNoise : Bool) : Bool :=
  inSensitiveArea && seriouslyDisruptiveNoise

theorem prohibition_iff (inSensitiveArea seriouslyDisruptiveNoise : Bool) :
    prohibited inSensitiveArea seriouslyDisruptiveNoise = true ↔
      inSensitiveArea = true ∧ seriouslyDisruptiveNoise = true := by
  cases inSensitiveArea <;> simp [prohibited]

example : prohibited true true = true := by decide
example : prohibited false true = false := by decide
example : prohibited true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«噪声污染防治»

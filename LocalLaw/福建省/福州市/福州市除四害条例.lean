import Std

/- 《福州市除四害条例》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f9b7d03a77
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
-/

namespace LocalLaw.«福建省».«福州市».«福州市除四害条例»

/- 原文
第一条　 
为了控制和消灭鼠、蚊、蝇、蟑螂等有害生物(以下统称四害)，防止疾病传播，保障人体健康，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例列明控制和消灭四害、防止疾病传播、保障人体健康 -/
def publicHealthPurposeCovered (pestControl preventsSpread protectsHealth : Bool) : Bool :=
  pestControl && preventsSpread && protectsHealth

theorem pestControlPurposeIncludesHealth (pestControl preventsSpread : Bool) :
    publicHealthPurposeCovered pestControl preventsSpread false = false := by
  simp [publicHealthPurposeCovered]

example : publicHealthPurposeCovered true true true = true := rfl
example : publicHealthPurposeCovered true false true = false := rfl

end LocalLaw.«福建省».«福州市».«福州市除四害条例»

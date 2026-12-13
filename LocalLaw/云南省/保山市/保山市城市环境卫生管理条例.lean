import Std

/- 《保山市城市环境卫生管理条例》
保山市人民代表大会常务委员会 · 索引公布日 2019-08-19，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
-/

namespace LocalLaw.«云南省».«保山市».«保山市城市环境卫生管理条例»

/- 原文
第二十三条　燃放烟花爆竹应当符合有关规定，产生的纸屑等废弃物由燃放单位或者个人及时清除。
-/

/- 燃放单位或者个人及其产生的废弃物。燃放应符合有关规定，产生的纸屑等废弃物由燃放者及时清除。 -/
def fireworksWasteComplies
    (followsRules createsWaste removedPromptlyByOperator : Bool) : Bool :=
  followsRules && (!createsWaste || removedPromptlyByOperator)

theorem fireworksWasteMustBeRemovedPromptly :
    fireworksWasteComplies true true false = false := by
  decide

example : fireworksWasteComplies true true true = true := by decide
example : fireworksWasteComplies false true true = false := by decide
example : fireworksWasteComplies true false false = true := by decide

end LocalLaw.«云南省».«保山市».«保山市城市环境卫生管理条例»

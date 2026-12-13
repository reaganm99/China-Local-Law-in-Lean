import Std

/- 《白山市农村人居环境治理条例》
白山市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
-/

namespace LocalLaw.«吉林省».«白山市».«白山市农村人居环境治理条例»

/- 原文
第三十条　任何单位和个人不得实施影响垃圾治理的下列行为：
（一）将建筑装修垃圾、有毒有害垃圾混入生活垃圾中；
（二）违法违规将城镇生活垃圾、建筑垃圾和工业固体废弃物等向农村转移；
（三）擅自拆除、迁移、改建、停用农村生活垃圾收集、转运、处理设施、场所或者改变其用途；
（四）法律法规禁止的其他行为。
-/

/- 第一项关于建筑装修垃圾混入生活垃圾的禁令。单位或个人把建筑装修垃圾混入生活垃圾时，触发该项禁令。 -/
def triggersRenovationWasteMixingBan
    (isRenovationWaste mixedIntoDomesticWaste : Bool) : Bool :=
  isRenovationWaste && mixedIntoDomesticWaste

theorem constructionWasteMixedWithDomesticWaste
    (isRenovationWaste mixedIntoDomesticWaste : Bool)
    (hRenovation : isRenovationWaste = true) (hMix : mixedIntoDomesticWaste = true) :
    triggersRenovationWasteMixingBan isRenovationWaste mixedIntoDomesticWaste = true := by
  simp [triggersRenovationWasteMixingBan, hRenovation, hMix]

example : triggersRenovationWasteMixingBan true true = true := by decide
example : triggersRenovationWasteMixingBan true false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市农村人居环境治理条例»

import Std

/- 《景德镇市陶瓷文化传承创新条例》
景德镇市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017d090547e4107d
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市陶瓷文化传承创新条例»

/- 原文
第二十四条　市、县（市、区）人民政府应当在土地储备或者开发利用时，对于可能存在文物遗存的土地，在依法完成考古调查、勘探、发掘前不得入库或者开发利用。
-/

/- 土地储备或开发利用中可能存在文物遗存的土地。可能存在文物遗存的土地，在依法完成考古调查、勘探、发掘前不得入库或者开发利用。 -/
inductive LandAction where
  | other
  | enterReserve
  | develop

def landActionProhibited (action : LandAction) (possibleRelics archaeologyComplete : Bool) : Bool :=
  match action with
  | .other => false
  | .enterReserve | .develop => possibleRelics && !archaeologyComplete

theorem possible_relics_block_both_land_actions (archaeologyComplete : Bool) :
    landActionProhibited .enterReserve true archaeologyComplete = !archaeologyComplete ∧
    landActionProhibited .develop true archaeologyComplete = !archaeologyComplete := by
  cases archaeologyComplete <;> decide

example : landActionProhibited .enterReserve true false = true := by decide
example : landActionProhibited .develop true true = false := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市陶瓷文化传承创新条例»

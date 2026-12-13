import Std

/- 《辽宁省法律援助条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2016-12-07
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省法律援助条例»

/- 原文
第二十八条　法律服务机构、法律援助人员承办法律援助事项情况和办案质量，应当作为对其业绩评估、表彰、奖励的重要依据。无正当理由拒绝承办法律援助事项的，不得给予与法律服务相关的表彰、奖励。
5.  权利和义务
-/

/- 仅核对第二句中与法律服务相关的表彰奖励限制，正当理由由外部核实。无正当理由拒绝承办法律援助事项的，不得给予与法律服务相关的表彰、奖励。 -/
def recognitionBar (refusedAid justified relatedToService : Bool) : Bool :=
  refusedAid && !justified && relatedToService

theorem justificationException (a b : Bool) : recognitionBar a true b = false := by
  simp [recognitionBar]
example : recognitionBar true false true = true := rfl
example : recognitionBar true false false = false := rfl
example : recognitionBar false false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省法律援助条例»

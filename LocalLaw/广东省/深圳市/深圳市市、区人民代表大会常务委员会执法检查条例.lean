import Std

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
深圳市人民代表大会常务委员会 · 索引公布日 2019-10-14，施行日 2019-10-14
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市市、区人民代表大会常务委员会执法检查条例»

/- 原文
第二十四条　市、区人大常委会的执法检查报告及审议意见，人民政府、人民法院或者人民检察院对其研究处理情况的报告，向本级人民代表大会代表通报并向社会公布。
-/

/- 执法检查相关报告及审议意见公开。条例所列执法检查材料应同时通报本级人大代表并向社会公布。 -/
def Article24Rule (notifiedRepresentatives published : Bool) : Bool :=
  notifiedRepresentatives && published

theorem article24_required : Article24Rule true true = true := rfl

example : Article24Rule true true = true := rfl
example : Article24Rule true false = false := rfl

end LocalLaw.«广东省».«深圳市».«深圳市市、区人民代表大会常务委员会执法检查条例»

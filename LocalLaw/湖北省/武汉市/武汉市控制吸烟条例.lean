import Std

/- 《武汉市控制吸烟条例》
武汉市人民代表大会常务委员会 · 索引公布日 2019-11-23，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市控制吸烟条例»

/- 原文
第二十八条　“12345”市长热线统一受理有关控制吸烟的咨询和投诉举报。
-/

/- 统一受理控烟咨询及举报投诉。市长热线12345统一受理控烟咨询投诉举报 -/
def smokingControlHotlineJurisdiction (municipal12345Hotline smokingControl consultation complaint report : Bool) : Bool :=
  municipal12345Hotline && smokingControl && (consultation || complaint || report)

theorem smokingControlHotlineJurisdictionBoundary :
    smokingControlHotlineJurisdiction true true true true true = true ∧ smokingControlHotlineJurisdiction true false true true true = false := by decide

example : smokingControlHotlineJurisdiction true true true true true = true := by decide
example : smokingControlHotlineJurisdiction true false true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市控制吸烟条例»

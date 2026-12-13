import Std

/- 《抚顺市矿山地质环境保护条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fe511c3f73
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市矿山地质环境保护条例»

/- 原文
第三条　矿山地质环境保护坚持积极保护、合理开发，预防为主、防治结合，谁开发谁保护、谁破坏谁治理、边开发边治理的原则。
-/

/- 开发者保护与破坏者治理。开发者承担保护责任，破坏者承担治理责任。 -/
def protectionDuties3 (develops damages : Bool) : List String :=
  (if develops then ["protect"] else []) ++ (if damages then ["restore"] else [])
theorem developerAndDamagerCarriesBothDuties :
    protectionDuties3 true true = ["protect", "restore"] := rfl
example : protectionDuties3 true false = ["protect"] := rfl
example : protectionDuties3 false true = ["restore"] := rfl
example : protectionDuties3 false false = [] := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市矿山地质环境保护条例»

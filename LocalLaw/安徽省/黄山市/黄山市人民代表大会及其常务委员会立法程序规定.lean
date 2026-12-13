import Std

/- 《黄山市人民代表大会及其常务委员会立法程序规定》
黄山市人民代表大会 · 索引公布日 2017-04-10，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a34026d18
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市人民代表大会及其常务委员会立法程序规定»

/- 原文
第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
-/

/- 制定依据。同时纳入立法法、地方组织法与本市实际。 -/
def procedureBasesCheck (legislation organization localConditions : Bool) : Bool := legislation && organization && localConditions

theorem procedureBases : procedureBasesCheck true true true = true := rfl

example : procedureBasesCheck true true true = true := rfl
example : procedureBasesCheck true false true = false := rfl

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
-/

/- 适用主体与活动。范围涵盖市人大及其常委会制定、修改、解释或废止地方性法规。 -/
def procedureScopeCheck (council standing enact amend interpret repeal : Bool) : Bool := (council || standing) && (enact || amend || interpret || repeal)

theorem procedureScope : procedureScopeCheck false true false false true false = true := rfl

example : procedureScopeCheck false true false false true false = true := rfl
example : procedureScopeCheck false false false false true false = false := rfl

end LocalLaw.«安徽省».«黄山市».«黄山市人民代表大会及其常务委员会立法程序规定»

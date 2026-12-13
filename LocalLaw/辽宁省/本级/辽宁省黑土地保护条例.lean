import Std

/- 《辽宁省黑土地保护条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省黑土地保护条例»

/- 原文
第二十四条　任何组织和个人不得有下列破坏黑土地资源和生态环境的行为：
（一）在黑土地上建窑、建坟；
（二）在黑土地上擅自建房、挖砂、采石、采矿、取土等；
（三）盗挖、滥挖和非法买卖黑土；
（四）在黑土地上倾倒不符合农用标准和环境保护标准的废水及倾倒、堆放、丢弃、遗撒固体废物；
（五）生产、销售和使用国家明令禁止的农业投入品以及其他有毒有害物质；
（六）使用不符合相应水质标准的灌溉用水；
（七）法律、法规规定的其他禁止行为。
-/

/- 黑土地上建窑、建坟及擅自建房的禁止情形。限于黑土地，建窑和建坟不带擅自限定，建房由擅自这一条件触发本模型中的禁止规则。 -/
inductive LandActivity where
  | kiln
  | grave
  | house

def prohibitedLandActivity (onBlackSoil authorized : Bool) (activity : LandActivity) : Bool :=
  onBlackSoil && (match activity with
    | .kiln | .grave => true
    | .house => !authorized)

theorem buildingWithAuthorizationOutsideModeledProhibition (onBlackSoil : Bool) :
    prohibitedLandActivity onBlackSoil true .house = false := by
  cases onBlackSoil <;> decide

example : prohibitedLandActivity true false .house = true := by decide
example : prohibitedLandActivity true true .grave = true := by decide
example : prohibitedLandActivity false false .kiln = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省黑土地保护条例»

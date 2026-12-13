import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第四十四条（节选）　向居民供热的用水价格，按照居民生活用水价格结算。
居民供热用水结算价格
-/
-- 只比较同一地区同期供热用水结算价和居民生活用水单价，以同一单位输入。
def residentialWater_4e963ceef32e_44 (toResidents forHeating : Bool) (settled domesticWater : Nat) : Bool :=
  toResidents && forHeating && settled == domesticWater
theorem rule_4e963ceef32e_44 : residentialWater_4e963ceef32e_44 true true 3 3 = true ∧ residentialWater_4e963ceef32e_44 true true 4 3 = false := by decide
example : residentialWater_4e963ceef32e_44 true true 3 3 = true := by decide
example : residentialWater_4e963ceef32e_44 true true 4 3 = false := by decide
example : residentialWater_4e963ceef32e_44 false true 3 3 = false := by decide
example : residentialWater_4e963ceef32e_44 true false 3 3 = false := by decide

end LocalLaw.Supplement

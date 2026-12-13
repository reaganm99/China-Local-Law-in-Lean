import Std

/- 《呼伦贝尔市城市养犬管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2020-04-24，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市养犬管理条例»

/- 原文
第十九条　除导盲犬和扶助犬外，禁止携犬进入下列场所：
（一）从事公务活动的机关、医院、学校、幼儿园等场所；
（二）候车厅、候机室、图书馆、博物馆、纪念馆、体育场馆、广场、饭店、商店、游乐场、影剧院、洗浴等公共场所；
（三）除出租车以外的公共交通工具；携犬乘坐出租车的，应当征得出租车驾驶员的同意，并将犬只装入犬袋、犬笼或者怀抱。
-/

/- 携犬乘坐出租车。对导盲犬和扶助犬以外的犬只，核对驾驶员同意及犬袋、犬笼或怀抱的携带方式。 -/
def taxiDogRuleMet
    (guideDog assistanceDog driverConsent inBag inCrate carried : Bool) : Bool :=
  (guideDog || assistanceDog) || (driverConsent && (inBag || inCrate || carried))

theorem ordinaryDogTaxiRideRequiresDriverConsent (inBag inCrate carried : Bool) :
    taxiDogRuleMet false false false inBag inCrate carried = false := by
  simp [taxiDogRuleMet]

example : taxiDogRuleMet false false true false true false = true := by decide
example : taxiDogRuleMet false false true false false false = false := by decide
example : taxiDogRuleMet false true false false false false = true := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市养犬管理条例»

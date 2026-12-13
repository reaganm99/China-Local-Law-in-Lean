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


/- 《呼伦贝尔市城市养犬管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2020-04-24，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市养犬管理条例».Extra17

/- 原文
第十七条　犬只出生满三个月或者免疫间隔期满的，养犬人应当携犬只到农牧部门确定的狂犬病定点免疫单位接种狂犬病疫苗。
狂犬病定点免疫单位应当对达到免疫条件的犬只注射狂犬病疫苗，并发放免疫证明材料。
狂犬病疫苗和免疫接种费用由养犬人承担。
-/

/- 养犬人费用承担。疫苗及接种费用由养犬人承担 -/
def ownerPays (ownerPaysVaccine ownerPaysService : Bool) : Bool :=
  ownerPaysVaccine && ownerPaysService

theorem ownerPays_requires_both (vaccine service : Bool) :
    ownerPays vaccine service = true ↔ vaccine = true ∧ service = true := by
  cases vaccine <;> cases service <;> decide

example : ownerPays true true = true := by decide
example : ownerPays false true = false := by decide

/- 原文
第二十五条　用于经营销售的犬只应当依法取得动物检疫合格证明，未按照规定对适龄犬只进行狂犬病免疫的，禁止经营销售。
-/

/- 经营销售的检疫凭证。用于经营销售的犬只须依法取得动物检疫合格证明 -/
def missingCertificate (forCommercialSale hasCertificate : Bool) : Bool :=
  forCommercialSale && !hasCertificate

theorem missingCertificate_requires_sale (forCommercialSale hasCertificate : Bool) :
    missingCertificate forCommercialSale hasCertificate = true ↔
      forCommercialSale = true ∧ hasCertificate = false := by
  cases forCommercialSale <;> cases hasCertificate <;> decide

example : missingCertificate true false = true := by decide
example : missingCertificate true true = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城市养犬管理条例».Extra17

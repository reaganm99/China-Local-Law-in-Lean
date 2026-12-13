import Std

/- 《山西省残疾人保障条例》
山西省人民代表大会常务委员会 · 索引公布日 2010-07-16，施行日 2010-10-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
-/

namespace LocalLaw.«山西省».«本级».«山西省残疾人保障条例»

/- 原文
第三十条　各级人民政府和社会应当采取下列措施，丰富残疾人的精神文化生活:
（一）培养残疾人文艺体育人才;
（二）组织、扶持残疾人开展群众性文化、体育、娱乐活动;
（三）组织和扶持盲文读物、盲人有声读物和其他残疾人读物的编写和出版，县级以上公共图书馆根据盲人的实际需要设立盲文读物及盲人有声读物图书室;
（四）文化、体育、娱乐和其他公共活动场所，为残疾人提供方便和照顾;
（五）省、市级电视台开办手语节目;
（六）其他措施。
-/

/- 第三项公共图书馆。以县级以上公共图书馆及实际需要为范围，记录盲文和有声读物图书室的设立要求 -/
def accessibleReadingRooms (countyLevelOrAbove actualNeed : Bool) : Bool × Bool :=
  let required := countyLevelOrAbove && actualNeed
  (required, required)

theorem countyLibraryProvidesBothFormats :
    accessibleReadingRooms true true = (true, true) := rfl

example : accessibleReadingRooms true false = (false, false) := rfl
example : accessibleReadingRooms false true = (false, false) := rfl

/- 原文
第三十九条　从事公共服务的企业事业单位和其他社会组织应当开办方便残疾人的优惠服务项目，减免贫困残疾人家庭的基本生活所用水、电、暖、气、物业、卫生、有线电视网络维护和固定电话月租费等费用。
盲人读物邮件免费寄递。
-/

/- 第一款基本生活费用。对由公共服务主体收取、属于贫困残疾人家庭基本生活用费的列明费用适用减免 -/
inductive ListedBasicLivingFee where
  | water | electricity | heating | gas | propertyManagement
  | sanitation | cableMaintenance | landlineMonthlyRent

def listedFeeReduction (publicServiceProvider eligibleHousehold basicLivingUse : Bool)
    (_fee : ListedBasicLivingFee) : Bool :=
  publicServiceProvider && eligibleHousehold && basicLivingUse

theorem qualifyingHouseholdWaterFeeIsReducible :
    listedFeeReduction true true true .water = true := rfl

example : listedFeeReduction true true true .gas = true := rfl
example : listedFeeReduction true false true .water = false := rfl
example : listedFeeReduction true true false .electricity = false := rfl

end LocalLaw.«山西省».«本级».«山西省残疾人保障条例»

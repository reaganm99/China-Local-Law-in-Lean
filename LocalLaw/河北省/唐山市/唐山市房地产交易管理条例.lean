import Std

/- 《唐山市房地产交易管理条例》
唐山市人民代表大会 · 索引公布日 2021-04-06，施行日 2021-04-06
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市房地产交易管理条例»

/- 原文
第八条　下列房地产不得转让：
（一）以出让方式取得土地使用权，未支付全部土地使用权出让金的；
（二）司法机关、行政机关依法裁定、决定查封或者以其他形式限制房地产权利的；
（三）依法收回土地使用权的；
（四）共有房地产，未经其他共有人书面同意的；
（五）权属有争议的；
（六）未依法登记的；
（七）不符合交易条件的保障性住房；
（八）法律、法规规定禁止转让的其他情形。
-/

/- 第一项和第四项转让限制。出让取得的土地使用权须缴清出让金，共有房地产须取得其他共有人书面同意 -/
def transferBarUnderItemsOneAndFour
    (landUseRightGranted premiumPaidInFull coOwned writtenConsent : Bool) : Bool :=
  (landUseRightGranted && !premiumPaidInFull) || (coOwned && !writtenConsent)

theorem payment_does_not_cure_missing_consent (landUseRightGranted : Bool) :
    transferBarUnderItemsOneAndFour landUseRightGranted true true false = true := by
  simp [transferBarUnderItemsOneAndFour]

example : transferBarUnderItemsOneAndFour true false false false = true := by decide
example : transferBarUnderItemsOneAndFour true true true true = false := by decide

/- 原文
第三十九条　出租住房的，应当以原设计的房间为最小出租单位，人均租住建筑面积不得低于所在地人民政府规定的最低标准，厨房、卫生间、阳台和地下储藏室不得出租供人员居住。
-/

/- 住房出租单元、面积和用途条件。以原设计房间为最小单位，人均面积达到地方最低标准，排除厨房、卫生间、阳台和地下储藏室供人居住 -/
inductive RentalSpace where
  | other | kitchen | bathroom | balcony | undergroundStorage

def residentialUseAllowed : RentalSpace → Bool
  | .other => true
  | _ => false

def meetsHousingRentalConditions
    (preservesOriginalRooms : Bool) (areaPerPerson minimumArea : Nat)
    (space : RentalSpace) : Bool :=
  preservesOriginalRooms && decide (minimumArea ≤ areaPerPerson) &&
    residentialUseAllowed space

theorem minimum_area_is_inclusive (minimumArea : Nat) :
    meetsHousingRentalConditions true minimumArea minimumArea .other = true := by
  simp [meetsHousingRentalConditions, residentialUseAllowed]

example : meetsHousingRentalConditions true 10 10 .other = true := by decide
example : meetsHousingRentalConditions true 9 10 .other = false := by decide
example : meetsHousingRentalConditions true 12 10 .balcony = false := by decide
example : meetsHousingRentalConditions false 12 10 .other = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市房地产交易管理条例»


/- 《唐山市房地产交易管理条例》
唐山市人民代表大会 · 索引公布日 2021-04-06，施行日 2021-04-06
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市房地产交易管理条例».Extra13

/- 原文
第十三条　商品房销售包括预售和现售，鼓励和推行现售。
-/

/- 商品房销售方式与现售鼓励。商品房销售包括预售和现售，条文鼓励推行现售 -/
def commercialHousingSale (commercialHousing presale completedHousingSale : Bool) : Bool :=
  commercialHousing && (presale || completedHousingSale)

theorem commercialHousingSaleBoundary :
    commercialHousingSale true true true = true ∧ commercialHousingSale false true true = false := by decide

example : commercialHousingSale true true true = true := by decide
example : commercialHousingSale false true true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市房地产交易管理条例».Extra13

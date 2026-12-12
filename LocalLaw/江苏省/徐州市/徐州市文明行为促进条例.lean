import Std

/- 《徐州市文明行为促进条例》
徐州市人民代表大会常务委员会 · 索引公布日 2021-02-02，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市文明行为促进条例»

/- 原文
第十九条　市场经营者应当文明经营，遵守下列行为规范：
（一）不得作虚假或者引人误解的宣传；
（二）不得价格欺诈；
（三）不得强迫交易；
（四）不得制假，不得售卖假冒伪劣产品；
（五）不得提供低俗、淫秽、色情等文化娱乐产品和服务；
（六）不得泄露顾客个人信息；
（七）其他文明经营的行为规范。
-/

/- 市场经营者宣传行为。虚假宣传和引人误解的宣传分别触发本项禁止 -/
def prohibitedPromotion (marketOperator falseClaim misleading : Bool) : Bool :=
  marketOperator && (falseClaim || misleading)

theorem misleadingPromotionProhibited :
    prohibitedPromotion true false true = true := by decide

example : prohibitedPromotion true true false = true := by decide
example : prohibitedPromotion true false false = false := by decide
example : prohibitedPromotion false true true = false := by decide

/- 原文
第三十条　县（市）区、镇（街道）、村（社区）应当成立新时代文明实践中心、所、站。
城乡社区、公共文化体育设施、机场、车站、政务大厅、医院、景区景点、商业大街等公共场所应当设立志愿服务标准化站点。
机场、车站、政务大厅、医院、景区景点、大型商场等公共场所应当设立母婴室，有条件的应当设置第三卫生间。
-/

/- 第三款所列公共场所设施。列举的公共场所应设母婴室，并在具备条件时设置第三卫生间 -/
inductive FacilityKind where
  | airport | station | governmentHall | hospital | scenicSite | largeMall | other

def expresslyListedFacility : FacilityKind → Bool
  | .airport | .station | .governmentHall | .hospital | .scenicSite | .largeMall => true
  | .other => false

def maternityRoomRequired (kind : FacilityKind) : Bool :=
  expresslyListedFacility kind

def thirdRestroomRequired (kind : FacilityKind) (hasConditions : Bool) : Bool :=
  expresslyListedFacility kind && hasConditions

theorem listedSiteWithConditionsRequiresBoth
    (kind : FacilityKind) (listed : expresslyListedFacility kind = true) :
    maternityRoomRequired kind = true ∧ thirdRestroomRequired kind true = true := by
  simp [maternityRoomRequired, thirdRestroomRequired, listed]

example : thirdRestroomRequired .station true = true := by decide
example : maternityRoomRequired .station = true ∧ thirdRestroomRequired .station false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市文明行为促进条例»

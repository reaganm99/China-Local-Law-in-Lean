import Std

/- 《日照市机动车停车条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-09-26，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
-/

namespace LocalLaw.«山东省».«日照市».«日照市机动车停车条例»

/- 原文
第十五条　下列公共建筑未配建停车位或者配建的停车位未达到配建标准和设计规范，客观条件允许的，应当补建或者改建：
（一）火车站、道路客运站、客运码头、机场以及公共交通与自用车辆换乘的枢纽站；
（二）体育场（馆）、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、贸易市场、商务办公楼等公共建筑。
-/

/- 所列公共建筑的车位补建或改建义务。所列公共建筑欠缺停车位或停车位未达配建标准和设计规范，且客观条件允许时，应当补建或者改建 -/
def parkingRetrofitRequired (coveredBuilding missingSpaces deficientSpaces feasible : Bool) :
    Bool :=
  coveredBuilding && (missingSpaces || deficientSpaces) && feasible

theorem retrofitNeedsFeasibleConditions (coveredBuilding missingSpaces deficientSpaces : Bool) :
    parkingRetrofitRequired coveredBuilding missingSpaces deficientSpaces false = false := by
  simp [parkingRetrofitRequired]

example : parkingRetrofitRequired true false true true = true := by decide
example : parkingRetrofitRequired false true true true = false := by decide

/- 原文
第三十三条　除机械式立体停车场外，实行政府定价或者政府指导价的公共停车场应当给予车辆不少于三十分钟的免费停放时间，机场、车站、码头、医院配建停车场的免费停放时间应当适当延长。
军车、警车、消防车、行政执法车、救护车、工程抢险车、市政服务车等在执行公务时实行免费停放。
残疾人持公安机关交通管理部门核发的残疾人专用驾驶证驾驶残疾人本人专用车辆，在公共停车场和住宅小区临时停车场停放时，免收停车费。
-/

/- 第一款公共停车场三十分钟免费下限。政府定价或政府指导价的公共停车场适用，机械式立体停车场除外，特定配建停车场的适当延长另依原文 -/
def publicParkingFreeMinimumMet
    (publicLot governmentPrice guidancePrice mechanical : Bool) (freeMinutes : Nat) : Bool :=
  !(publicLot && (governmentPrice || guidancePrice) && !mechanical) ||
    decide (30 ≤ freeMinutes)

theorem governmentPricedPublicLotBelowMinimum (freeMinutes : Nat) (short : freeMinutes < 30) :
    publicParkingFreeMinimumMet true true false false freeMinutes = false := by
  simp [publicParkingFreeMinimumMet, Nat.not_le.mpr short]

example : publicParkingFreeMinimumMet true false true false 30 = true := by decide
example : publicParkingFreeMinimumMet true false true false 29 = false := by decide
example : publicParkingFreeMinimumMet true true false true 0 = true := by decide

end LocalLaw.«山东省».«日照市».«日照市机动车停车条例»

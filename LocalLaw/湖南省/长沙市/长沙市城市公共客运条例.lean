import Std

/- 《长沙市城市公共客运条例》
长沙市人民代表大会常务委员会 · 索引公布日 2005-10-24
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市公共客运条例»

/- 原文
第十九条　利用城市公共客运设施和运营车辆设置广告的，除应当符合广告、市容、车辆管理的法律法规外，还应当符合城市公共客运设施管理规范，不得影响车辆安全运营和服务标识、车辆号牌的识别。
-/

/- 广告设置条件。设置广告应符合法律法规和设施管理规范，且不得影响安全运营或服务标识、号牌识别 -/
def adMeetsArticle (followsLaws followsFacilityRules safeOperation
    serviceSignsReadable platesReadable : Bool) : Bool :=
  followsLaws && followsFacilityRules && safeOperation && serviceSignsReadable && platesReadable

theorem obscuredPlateFailsAdRequirements (laws rules safe signs : Bool) :
    adMeetsArticle laws rules safe signs false = false := by
  simp [adMeetsArticle]

example : adMeetsArticle true true true true true = true := by decide
example : adMeetsArticle true false true true true = false := by decide

/- 原文
第四十三条　未取得线路经营许可证、出租汽车车辆运营证的车辆，不得用于城市公共客运运营，不得擅自安装顶灯、计价器等与城市公共客运有关的配套设备，不得伪造、套用公共客运车辆专用号牌和服务标识标志。
禁止利用摩托车、客货两用车、残疾人专用车等非法从事城市公共客运活动，禁止异地出租汽车从事起点和终点都在本市市区的运营活动。
-/

/- 异地出租汽车运营限制。禁止异地出租汽车从事起点和终点均在本市市区的运营活动 -/
def outsideTaxiTripProhibited (outsideTaxi cityOrigin cityDestination : Bool) : Bool :=
  outsideTaxi && cityOrigin && cityDestination

theorem outsideTaxiCityOriginOnly :
    outsideTaxiTripProhibited true true false = false := by decide

example : outsideTaxiTripProhibited true true true = true := by decide
example : outsideTaxiTripProhibited false true true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市公共客运条例»


/- 《长沙市城市公共客运条例》
长沙市人民代表大会常务委员会 · 索引公布日 2005-10-24
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市城市公共客运条例».Extra29

/- 原文
第二十九条　出租汽车驾驶人具备下列基本条件的，由公共客运主管部门核发客运服务资格证：
（一）符合岗位需要的身体条件和年龄要求，无传染性疾病；
（二）持有与准驾车型一致的驾驶证并经从业资格培训合格；
被吊销客运服务资格证的驾驶人，从吊销之日起满5年方可申领客运服务资格证。
-/

/- 全文。符合身体年龄及无传染性疾病条件，持匹配驾照并培训合格，可由主管部门发证；被吊销满五年才可申领。 -/
def taxiCredentialEligible29 (physicalAgeCompatible noInfectiousDisease matchingLicense trained revoked : Bool)
    (elapsedYears : Nat) : Bool :=
  physicalAgeCompatible && noInfectiousDisease && matchingLicense && trained &&
    (!revoked || decide (5 ≤ elapsedYears))
theorem taxiCredentialAfterFive29 : taxiCredentialEligible29 true true true true true 5 = true := by decide
example : taxiCredentialEligible29 true true true true false 0 = true := by decide
example : taxiCredentialEligible29 true true true true true 4 = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市城市公共客运条例».Extra29

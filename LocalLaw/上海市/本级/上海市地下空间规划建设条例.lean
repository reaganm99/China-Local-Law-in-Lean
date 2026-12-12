import Std

/- 《上海市地下空间规划建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-12-30，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
-/

namespace LocalLaw.«上海市».«上海市地下空间规划建设条例»

/- 原文
第十八条　地上的建设用地使用权人可以申请开发其建设用地范围内的地下空间，但市政基础设施、民防工程等公益性建设项目需要使用地下空间的除外。
地上的建设用地使用权人开发其建设用地范围内的地下空间的，应当符合控制性详细规划的要求。
-/

/- 地上建设用地使用权人在其用地范围内申请开发地下空间。公益性项目需要使用地下空间时，排除本款的申请许可。 -/
def mayApplyForUndergroundDevelopment (surfaceRight withinSite publicNeed : Bool) : Bool :=
  surfaceRight && withinSite && !publicNeed

theorem publicNeedBlocksApplication (surfaceRight withinSite : Bool) :
    mayApplyForUndergroundDevelopment surfaceRight withinSite true = false := by
  cases surfaceRight <;> cases withinSite <;> decide

example : mayApplyForUndergroundDevelopment true true false = true := by decide
example : mayApplyForUndergroundDevelopment true true true = false := by decide
example : mayApplyForUndergroundDevelopment true false false = false := by decide

/- 原文
第十九条　地下建设项目的建设用地使用权出让，应当采用招标、拍卖、挂牌的方式，但符合下列情形之一的，可以采用协议方式出让：
（一）附着于地下交通设施等公益性项目且不具备独立开发条件的经营性地下建设项目；
（二）地上的建设用地使用权人在其建设用地范围内单建的经营性地下建设项目；
（三）国家和本市规定的其他符合协议出让条件的情形。
-/

/- 地下建设项目建设用地使用权的出让。协议出让许可涵盖三种择一情形，分别编码公益性项目附着且不可独立开发、地上用地使用权人在其范围内单建的经营性项目，以及其他法定情形。 -/
def mayGrantByAgreement
    (commercial attachedToPublicProject independentlyDevelopable
      surfaceRight withinSite separatelyBuilt otherStatutoryGround : Bool) : Bool :=
  (commercial && attachedToPublicProject && !independentlyDevelopable) ||
    (commercial && surfaceRight && withinSite && separatelyBuilt) ||
    otherStatutoryGround

theorem independentProjectNeedsAnotherException (attachedToPublicProject withinSite separatelyBuilt : Bool) :
    mayGrantByAgreement true attachedToPublicProject true false withinSite separatelyBuilt false =
      false := by
  cases attachedToPublicProject <;> cases withinSite <;> cases separatelyBuilt <;> decide

example : mayGrantByAgreement true true false false false false false = true := by decide
example : mayGrantByAgreement true true true false false false false = false := by decide
example : mayGrantByAgreement true false true true true true false = true := by decide
example : mayGrantByAgreement false false true false false false true = true := by decide

/- 原文
第三十二条　建设单位违反本条例第二十六条第二款规定，未通知测绘单位对地下管线工程进行跟踪测量的，由规划资源行政管理部门责令限期改正；逾期未改正的，处补测费用两倍以上三倍以下的罚款。
-/

/- 地下管线跟踪测量漏通知后逾期未改正的罚款。以漏通知及逾期未改正为罚款触发条件，罚款为补测费用两倍以上三倍以下。 -/
def resurveyFineAllowed (omittedNotice failedToCorrectInTime : Bool)
    (resurveyCost fine : Nat) : Bool :=
  omittedNotice && failedToCorrectInTime &&
    decide (2 * resurveyCost ≤ fine ∧ fine ≤ 3 * resurveyCost)

theorem twiceResurveyCostWithinRange (resurveyCost : Nat) :
    resurveyFineAllowed true true resurveyCost (2 * resurveyCost) = true := by
  have bounds : 2 * resurveyCost ≤ 2 * resurveyCost ∧ 2 * resurveyCost ≤ 3 * resurveyCost := by
    omega
  simp [resurveyFineAllowed, bounds]

example : resurveyFineAllowed true true 100 300 = true := by decide
example : resurveyFineAllowed true true 100 301 = false := by decide
example : resurveyFineAllowed true false 100 200 = false := by decide

end LocalLaw.«上海市».«上海市地下空间规划建设条例»

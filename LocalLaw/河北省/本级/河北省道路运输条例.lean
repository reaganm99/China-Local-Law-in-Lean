import Std

/- 《河北省道路运输条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
-/

namespace LocalLaw.«河北省».«本级».«河北省道路运输条例»

/- 原文
第二十一条　城市公共汽电车客运应当按照确定的线路、站点、班次和时间经营，按照核准收费标准收费，不得拒绝享受减免票待遇的乘客乘车。
-/

/- 城市公共汽电车客运。经营应遵守确定的线路、站点、班次和时间，按核准标准收费，并保障减免票乘客乘车 -/
def cityTransitComplies (route stops trips timing approvedFare discounted admitted : Bool) : Bool :=
  route && stops && trips && timing && approvedFare && (!discounted || admitted)

theorem discountedPassengerAdmitted (route stops trips timing fare admitted : Bool)
    (h : cityTransitComplies route stops trips timing fare true admitted = true) :
    admitted = true := by
  cases admitted <;> simp [cityTransitComplies] at h ⊢

example : cityTransitComplies true true true true true true true = true := by decide
example : cityTransitComplies true true true true true true false = false := by decide

/- 原文
第三十条　巡游车经营权期限届满的，经营者应当到所在地交通运输主管部门办理退出经营手续，交回巡游车经营许可证件，相关经营车辆应当变更车体颜色并交回专用标志、计价器等专用设施。需要延续经营的，经营者应当重新提出申请。
-/

/- 巡游车经营权届满后的经营者手续。经营者办理属地退出手续并交回经营许可证件，需要延续经营时还须重新申请 -/
def expiredTaxiOperatorFormsComplete (localExit licenceReturned seekingContinuation reapplied : Bool) :
    Bool :=
  localExit && licenceReturned && (!seekingContinuation || reapplied)

theorem continuationRequiresNewApplication (localExit licenceReturned : Bool) :
    expiredTaxiOperatorFormsComplete localExit licenceReturned true false = false := by
  simp [expiredTaxiOperatorFormsComplete]

example : expiredTaxiOperatorFormsComplete true true false false = true := by decide
example : expiredTaxiOperatorFormsComplete true true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省道路运输条例»

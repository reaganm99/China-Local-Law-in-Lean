import Std

/- 《黑河市市容和环境卫生管理条例》
黑河市人民代表大会常务委员会 · 索引公布日 2017-10-17，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市市容和环境卫生管理条例»

/- 原文
第二十六条　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散体、流体物料的车辆，应当采取密闭措施，按照规定的路线、时间行驶，运输过程中不得遗撒、泄漏污染道路，不得沿途倾倒。
-/

/- 散体与流体物料运输。运输车辆须密闭并按规定路线、时间行驶，避免遗撒、泄漏污染道路和沿途倾倒 -/
def MaterialTransportCompliant (coveredCargo sealed prescribedRoute prescribedTime
    spillOrLeakPollutesRoad dumpsEnRoute : Bool) : Prop :=
  coveredCargo = true →
    sealed = true ∧ prescribedRoute = true ∧ prescribedTime = true ∧
      spillOrLeakPollutesRoad = false ∧ dumpsEnRoute = false

theorem coveredTransportRequiresSealingRouteAndTime (sealed route time pollution dumping : Bool)
    (compliant : MaterialTransportCompliant true sealed route time pollution dumping) :
    sealed = true ∧ route = true ∧ time = true := by
  obtain ⟨sealedOk, routeOk, timeOk, _, _⟩ := compliant rfl
  exact ⟨sealedOk, routeOk, timeOk⟩

example : MaterialTransportCompliant true true true true false false := by
  unfold MaterialTransportCompliant
  decide

example : ¬ MaterialTransportCompliant true true true false false false := by
  unfold MaterialTransportCompliant
  decide

/- 原文
第五十四条　居民装饰装修房屋产生的垃圾，应当袋装收集，按照居民委员会或者物业服务单位指定的地点堆放，由居民或者其委托的居民委员会、物业服务单位在七日内清运到市容环境卫生主管部门指定的消纳场所。
-/

/- 居民装修垃圾收集及清运。居民装修垃圾须袋装并堆放在居委会或物业指定地点，居民或其委托的居委会、物业须在七日内清运至主管部门指定消纳场所 -/
def RenovationWasteCompliant (bagged designatedPile authorizedHauler designatedFacility : Bool)
    (elapsedDays : Nat) : Prop :=
  bagged = true ∧ designatedPile = true ∧ authorizedHauler = true ∧
    designatedFacility = true ∧ elapsedDays ≤ 7

theorem lateRenovationWasteRemovalFails (bagged pile hauler facility : Bool) (days : Nat)
    (late : 7 < days) : ¬ RenovationWasteCompliant bagged pile hauler facility days := by
  intro compliant
  exact (Nat.not_le_of_lt late) compliant.2.2.2.2

example : RenovationWasteCompliant true true true true 7 := by
  unfold RenovationWasteCompliant
  decide

example : ¬ RenovationWasteCompliant true true true true 8 := by
  unfold RenovationWasteCompliant
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市市容和环境卫生管理条例»

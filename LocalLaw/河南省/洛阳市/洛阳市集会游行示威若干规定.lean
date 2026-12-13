import Std

/- 《洛阳市集会游行示威若干规定》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284696e805b5
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市集会游行示威若干规定»

/- 原文
第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的城市区公安分局、县公安局；游行、示威路线经过本市两个以上县（市、区）的，主管机关为市公安局。
-/

/- 举行地和跨县级区域的主管机关。集会、游行和示威一般由举行地的城市区公安分局或县公安局主管。游行、示威路线跨本市两个以上县级区域时由市公安局主管。 -/
inductive AssemblyAuthority where
  | cityDistrictBranch
  | countyBureau
  | municipalBureau
  deriving DecidableEq

def assemblyAuthority (marchOrDemonstration urbanDistrict : Bool) (routeAreas : Nat) :
    AssemblyAuthority :=
  if marchOrDemonstration && decide (2 ≤ routeAreas) then .municipalBureau
  else if urbanDistrict then .cityDistrictBranch else .countyBureau

theorem two_areas_use_city_authority (urbanDistrict : Bool) :
    assemblyAuthority true urbanDistrict 2 = .municipalBureau := by
  simp [assemblyAuthority]

example : assemblyAuthority false true 2 = .cityDistrictBranch := by decide
example : assemblyAuthority true false 1 = .countyBureau := by decide

/- 原文
第二十二条　集会、游行、示威的时间限于早六时至晚十时。经当地人民政府批准的除外。
-/

/- 通常活动时段与当地人民政府批准。集会、游行和示威通常限于 06:00 至 22:00，经当地人民政府批准可例外。时间以同日自零时起的分钟数表示。 -/
def assemblyTimeAllowed (minuteOfDay : Nat) (locallyApproved : Bool) : Bool :=
  locallyApproved || decide (360 ≤ minuteOfDay ∧ minuteOfDay ≤ 1320)

theorem approved_time_exception (minuteOfDay : Nat) :
    assemblyTimeAllowed minuteOfDay true = true := by
  simp [assemblyTimeAllowed]

example : assemblyTimeAllowed 360 false = true := by decide
example : assemblyTimeAllowed 1320 false = true := by decide
example : assemblyTimeAllowed 1321 false = false := by decide
example : assemblyTimeAllowed 359 false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市集会游行示威若干规定»

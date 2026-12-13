import Std

/-
《荆州市中心城区机动车停车条例》 · 2021年10月27日荆州市人大常委会通过，2021年11月26日湖北省人大常委会批准，2022年1月1日公布，2022年3月1日施行
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
-/

/- 原文 · 第二十五条
第二十五条　有下列情形之一的，应当免收机动车停车服务费：
（一）停车时间不足三十分钟的车辆；
（二）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
（三）在市人民政府批准的免费时段和场所停放的车辆；
（四）根据有关法律、法规规定，应当免收停车服务费的车辆。
-/

namespace LocalLaw.«湖北省».«荆州市».«机动车停车»

/- 假定停车位于中心城区且属于本条例适用范围。时长按秒比较，
   避免将不足三十分钟与恰满三十分钟混同。其余免收事由由事实输入给出。 -/
def mustWaiveFee (durationSeconds : Nat) (qualifyingVehicleOnDuty
    governmentApprovedFreeTimeAndPlace otherwiseExemptByLaw : Bool) : Bool :=
  decide (durationSeconds < 30 * 60) || qualifyingVehicleOnDuty ||
    governmentApprovedFreeTimeAndPlace || otherwiseExemptByLaw

theorem exemptionWithoutOtherGrounds (durationSeconds : Nat) :
    mustWaiveFee durationSeconds false false false = true ↔
      durationSeconds < 30 * 60 := by
  simp [mustWaiveFee]

example : mustWaiveFee 1799 false false false = true := by decide
example : mustWaiveFee 1800 false false false = false := by decide
example : mustWaiveFee 1800 true false false = true := by decide

end LocalLaw.«湖北省».«荆州市».«机动车停车»


/- 《荆州市中心城区机动车停车条例》
荆州市人民代表大会常务委员会 · 索引公布日 2022-01-01，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市中心城区机动车停车条例».Extra40

/- 原文
第四十条　本条例所称中心城区由市人民政府根据荆州市国土空间规划等确定具体区域。
-/

/- 本条例所称中心城区具体区域的确定。由荆州市人民政府根据荆州市国土空间规划等确定具体区域。 -/
inductive DefiningAuthority where
  | municipalPeopleGovernment
  | other
  deriving DecidableEq

def validAreaDetermination (authority : DefiningAuthority) (basedOnSpatialPlanningAndRelatedGrounds : Bool) : Bool :=
  decide (authority = .municipalPeopleGovernment) && basedOnSpatialPlanningAndRelatedGrounds

theorem otherAuthorityInsufficient (grounds : Bool) :
    validAreaDetermination .other grounds = false := by
  cases grounds <;> decide

example : validAreaDetermination .municipalPeopleGovernment true = true := by decide
example : validAreaDetermination .municipalPeopleGovernment false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市中心城区机动车停车条例».Extra40

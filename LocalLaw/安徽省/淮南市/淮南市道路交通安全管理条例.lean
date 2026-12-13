import Std

/- 《淮南市道路交通安全管理条例》
淮南市人民代表大会常务委员会 · 施行日 2011-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市道路交通安全管理条例»

/- 原文
第十七条　机动车所有人应当依法及时将达到报废标准的机动车交售给报废汽车回收（拆解）企业。
对扣留的拼装或者已达到报废标准上道路行使的机动车，经市、县公安机关交通管理部门批准后，予以收缴，并及时交报废汽车回收（拆解）企业拆解；所得款项纳入道路交通事故社会救助基金。
-/

/- 第一款交售义务。机动车达到报废标准时，所有人应当依法及时交售给报废汽车回收（拆解）企业。 -/
def meetsScrapSaleDuty (meetsScrapStandard soldInTime soldToRecycler : Bool) : Bool :=
  !meetsScrapStandard || (soldInTime && soldToRecycler)

theorem lateSaleDoesNotMeetScrapDuty (soldToRecycler : Bool) :
    meetsScrapSaleDuty true false soldToRecycler = false := by
  rfl

example : meetsScrapSaleDuty true true true = true := by decide
example : meetsScrapSaleDuty true true false = false := by decide
example : meetsScrapSaleDuty false false false = true := by decide

/- 原文
第二十条　新建、改建、扩建城市道路应当同时组织交通设计，并征求公安机关交通管理部门的意见。
智能交通项目设备、监控设备、交通信号灯、交通标志、交通标线、隔离设施、无障碍设施等交通安全设施，应当与道路主体工程同步投入使用。未经验收或者验收不合格的，道路不得投入使用。竣工验收应当通知公安机关交通管理部门参加。
-/

/- 第一款和第二款验收要求。新建、改建、扩建城市道路应同时组织交通设计并征求公安机关交通管理部门意见，未经验收或验收不合格的道路不得投入使用。 -/
inductive UrbanRoadProject where
  | newRoad | reconstruction | expansion
  deriving DecidableEq

def meetsRoadDesignRequirements (_project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool) : Bool :=
  concurrentTrafficDesign && consultedTrafficAuthority

inductive RoadAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def meetsModeledRoadRequirements (project : UrbanRoadProject)
    (concurrentTrafficDesign consultedTrafficAuthority : Bool)
    (acceptance : RoadAcceptance) : Bool :=
  meetsRoadDesignRequirements project concurrentTrafficDesign consultedTrafficAuthority &&
    decide (acceptance = .passed)

theorem completedDesignCannotReplaceAcceptance (project : UrbanRoadProject) :
    meetsModeledRoadRequirements project true true .pending = false := by
  rfl

example : meetsModeledRoadRequirements .newRoad true true .passed = true := by decide
example : meetsModeledRoadRequirements .reconstruction true true .failed = false := by decide
example : meetsModeledRoadRequirements .expansion true false .passed = false := by decide

/- 原文
第五十条　道路交通事故损害赔偿争议，当事人可以自行协商解决，或者共同请求公安机关交通管理部门、人民调解机构调解，或者申请仲裁机构仲裁，也可以直接向人民法院提起民事诉讼。
-/

/- 损害赔偿争议解决途径。当事人可自行协商，可共同请求公安机关交通管理部门或人民调解机构调解，可申请仲裁，也可直接提起民事诉讼。 -/
inductive CompensationDisputeRoute where
  | negotiation | trafficPoliceMediation | peoplesMediation | arbitration | civilAction

def meetsArticle50RequestRule (route : CompensationDisputeRoute)
    (jointRequest : Bool) : Bool :=
  match route with
  | .trafficPoliceMediation | .peoplesMediation => jointRequest
  | .negotiation | .arbitration | .civilAction => true

theorem directCivilActionDoesNotRequireJointMediationRequest (jointRequest : Bool) :
    meetsArticle50RequestRule .civilAction jointRequest = true := by
  rfl

example : meetsArticle50RequestRule .trafficPoliceMediation true = true := by decide
example : meetsArticle50RequestRule .peoplesMediation false = false := by decide
example : meetsArticle50RequestRule .civilAction false = true := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市道路交通安全管理条例»


/- 《淮南市道路交通安全管理条例》
淮南市人民代表大会常务委员会 · 施行日 2011-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市道路交通安全管理条例».Extra10

/- 原文
第十条　市区范围内停止办理正三轮摩托车的登记。
-/

/- 市区停止正三轮摩托车登记。在市区范围停止办理正三轮摩托车登记 -/
def tricycleRegistrationStopped (urbanArea threeWheelMotorcycle : Bool) : Bool :=
  urbanArea && threeWheelMotorcycle

theorem tricycleDistrictRestriction (vehicle : Bool) :
    tricycleRegistrationStopped false vehicle = false := by simp [tricycleRegistrationStopped]

example : tricycleRegistrationStopped true true = true := by decide
example : tricycleRegistrationStopped true false = false := by decide

/- 原文
第十五条　持军队、武装警察部队机动车驾驶证的人员，应当自复员、退伍、转业之日起一年内到公安机关交通管理部门办理机动车驾驶证申请手续。
-/

/- 驾驶证申请的一年期限及受理部门。持军队或武警驾照者复员退伍转业后一年内向公安交通管理部门申请驾照 -/
def convertedLicenseApplicationTimely
    (militaryOrArmedPoliceLicense qualifyingDeparture trafficAuthority : Bool) (months : Nat) : Bool :=
  militaryOrArmedPoliceLicense && qualifyingDeparture && trafficAuthority && decide (months ≤ 12)

theorem militaryDriverApplicationYear :
    convertedLicenseApplicationTimely true true true 12 = true ∧
    convertedLicenseApplicationTimely true true true 13 = false := by decide

example : convertedLicenseApplicationTimely true true true 0 = true := by decide
example : convertedLicenseApplicationTimely true true false 1 = false := by decide

/- 原文
第五十五条　机动车驾驶人有下列情形之一的，处一百元罚款:
（一）用全挂车、载运危险物品的机动车牵引车辆的；
（二）校车、接送员工的单位客车，未在指定地点停靠的；
（三）轮式专用机械车未按指定时间和路线行驶的；
（四）等待通行信号临时停车时，允许乘车人上下车辆的；
（五）驾驶机动车进行商业宣传妨碍其他车辆通行的；
（六）从事工程渣土、垃圾、煤炭等散装物品运输的机动车，未按规定实施封闭化运输的；
（七）机动车在高架道路、隧道、立交桥桥面或者下穿道路发生故障停车后，不按规定开启报警闪光灯，设置警告标志或者未及时将机动车移至不妨碍交通的地方停放的；
（八）在设置出租汽车上下站点的路段，出租汽车在站点外等客、上下客或在站点内滞留等客的。
-/

/- 机动车列明违法的一百元罚款。驾驶人有条列任一违法情形处一百元罚款 -/
def motorTrafficListedOffenseFine (motorVehicleDriver listedTrafficBreach : Bool) (yuan : Nat) : Bool :=
  motorVehicleDriver && listedTrafficBreach && decide (yuan = 100)

theorem motorTrafficFixedFine :
    motorTrafficListedOffenseFine true true 100 = true ∧
    motorTrafficListedOffenseFine true true 101 = false := by decide

example : motorTrafficListedOffenseFine true true 100 = true := by decide
example : motorTrafficListedOffenseFine true false 100 = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市道路交通安全管理条例».Extra10

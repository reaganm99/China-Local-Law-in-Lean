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

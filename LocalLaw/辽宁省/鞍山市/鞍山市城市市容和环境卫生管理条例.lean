import Std

/- 《鞍山市城市市容和环境卫生管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例»

/- 原文
第十三条　任何单位和个人因建设等需要在沿街设置临时建筑物或其它设施的，必须按规定的造型和指定的地点设置，由市容和环境卫生行政主管部门、公安交通管理部门核发临时占道许可证，交纳占道费后，方可施工。
经批准设置的临时建筑物，须按市容和环境卫生行政主管部门规定的标准和要求进行景点式美化，保持其整洁完好。不准超占面积或在外设置柜台、堆放物品。
-/

/- 沿街临时设施施工前置条件。按规定造型、在指定地点设置，取得临时占道许可证并缴纳占道费后方可施工。 -/
def canStartTemporaryWork (requiredDesign designatedLocation permitIssued occupationFeePaid : Bool) :
    Bool :=
  requiredDesign && designatedLocation && permitIssued && occupationFeePaid

theorem unpaid_occupation_fee_blocks_work (design location permit : Bool) :
    canStartTemporaryWork design location permit false = false := by
  simp [canStartTemporaryWork]

example : canStartTemporaryWork true true true true = true := by decide
example : canStartTemporaryWork true true false true = false := by decide

/- 原文
第二十七条　清掏下水道、工程井、窨井的单位，应将污物立即运走；安装电柱、标志杆、广告牌等产生的残土，安装单位或个人应及时清除；栽植、整修树木花草遗留的渣土、枝叶等，栽植、整修单位应当天清除。
-/

/- 三类作业的清除时限。清掏井道的污物应立即运走，安装作业残土应及时清除，栽植整修遗留物应当天清除。 -/
inductive MunicipalWork where
  | wellCleaning | fixtureInstallation | gardening

def removalOnTime (work : MunicipalWork) (immediate timely sameDay : Bool) : Bool :=
  match work with
  | .wellCleaning => immediate
  | .fixtureInstallation => timely
  | .gardening => sameDay

theorem well_waste_requires_immediate_removal (timely sameDay : Bool) :
    removalOnTime .wellCleaning false timely sameDay = false := rfl

example : removalOnTime .gardening false false true = true := by decide
example : removalOnTime .wellCleaning false true true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例»


/- 《鞍山市城市市容和环境卫生管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例».Extra16

/- 原文
第十六条　经批准设置的机动车、非机动车停（存）车场，要设立明显界限标志，场内车辆摆放整齐。
-/

/- 获批停车存车场的标界和车辆摆放。经批准设置的机动车或非机动车停车场设明显界限并整齐摆放车辆 -/
def approvedParkingLotOrganization (approvedParkingLot visibleBoundaries orderlyVehicles : Bool) : Bool :=
  approvedParkingLot && visibleBoundaries && orderlyVehicles

theorem approvedParkingLotOrganizationBoundary :
    approvedParkingLotOrganization true true true = true ∧ approvedParkingLotOrganization true true false = false := by decide

example : approvedParkingLotOrganization true true true = true := by decide
example : approvedParkingLotOrganization true true false = false := by decide

/- 原文
第十八条　道路两侧的草坪、花坛、街心游园、植物小品及其它绿化设施应保持美观完好，缺株枯死或设施破损的，产权单位和责任单位应及时补植、修整。
-/

/- 道路绿化缺损修复义务。道路两侧绿化设施缺株枯死或破损时产权和责任单位及时补植修整 -/
def roadsideLandscapeRepairRequired (roadsideLandscape deadOrMissingPlants damagedFacility responsibleOrOwnerUnit : Bool) : Bool :=
  roadsideLandscape && (deadOrMissingPlants || damagedFacility) && responsibleOrOwnerUnit

theorem roadsideLandscapeRepairRequiredBoundary :
    roadsideLandscapeRepairRequired true true true true = true ∧ roadsideLandscapeRepairRequired true true true false = false := by decide

example : roadsideLandscapeRepairRequired true true true true = true := by decide
example : roadsideLandscapeRepairRequired true true true false = false := by decide

/- 原文
第三十二条　鞍山市城市市区内各医院、屠宰、生物制品厂等单位的含细菌病毒垃圾，必须由市有毒有菌垃圾焚烧管理站统一清运和焚烧处理，并按规定交纳清运、焚烧处理费。县人民政府应根据当地实际，采取措施，对含细菌病毒的垃圾进行统一处理。
-/

/- 市区所列单位的统一清运处理费。鞍山市城市市区的所列单位就其管理范围内的垃圾依法缴纳清运处理费用 -/
def regulatedSanitationWasteFee (urbanArea listedUnit coveredWaste removalOrDisposalFeeUnderRules : Bool) : Bool :=
  urbanArea && listedUnit && coveredWaste && removalOrDisposalFeeUnderRules

theorem regulatedSanitationWasteFeeBoundary :
    regulatedSanitationWasteFee true true true true = true ∧ regulatedSanitationWasteFee true true true false = false := by decide

example : regulatedSanitationWasteFee true true true true = true := by decide
example : regulatedSanitationWasteFee true true true false = false := by decide

/- 原文
第三十三条　各单位的厕所和化粪池要及时清掏、清扫，无清掏能力的，可委托市容和环境卫生行政主管部门有偿服务。医疗单位的粪便，必须进行无害化处理，经市容和环境卫生行政主管部门、卫生防疫部门鉴定后方可排放。
掏运粪便的人员与车辆要服从管理，做到及时清掏，作业现场要清理干净，保持粪便清运车整洁。
任何单位和个人都不准在市区内擅自设置临时垃圾排放场和储粪点。
-/

/- 限制擅设市区临时垃圾排放和储粪点。单位和个人未经允许不得在市区设置条列场点 -/
def unauthorizedUrbanDisposalSiteProhibited (withinUrbanArea unitOrPerson temporaryDump wasteStorageSite authorized : Bool) : Bool :=
  withinUrbanArea && unitOrPerson && (temporaryDump || wasteStorageSite) && !authorized

theorem unauthorizedUrbanDisposalSiteProhibitedBoundary :
    unauthorizedUrbanDisposalSiteProhibited true true true true false = true ∧ unauthorizedUrbanDisposalSiteProhibited true true true true true = false := by decide

example : unauthorizedUrbanDisposalSiteProhibited true true true true false = true := by decide
example : unauthorizedUrbanDisposalSiteProhibited true true true true true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例».Extra16

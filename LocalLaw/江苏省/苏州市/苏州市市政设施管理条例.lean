import Std

/- 《苏州市市政设施管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2016-05-31，施行日 2016-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市市政设施管理条例»

/- 原文
第二十一条　需要依附于城市道路设置设施的，应当报经市政设施行政主管部门和公安机关交通管理部门批准并缴纳城市道路占用费后方可实施。
设置交通安全、治安岗亭、公交场站、环卫等社会公益性设施，经批准，可以免收城市道路占用费。
-/

/- 道路附属设施设置。设置时须取得两部门批准，缴纳占用费，或者属社会公益性设施且获准免缴。 -/
def roadFacilityMayProceed (municipalApproval trafficApproval paid publicFacility waiverApproved : Bool) : Bool :=
  municipalApproval && trafficApproval && (paid || (publicFacility && waiverApproved))

theorem publicFacilityWaiverRetainsDualApproval (municipalApproval trafficApproval : Bool) :
    roadFacilityMayProceed municipalApproval trafficApproval false true true =
      (municipalApproval && trafficApproval) := by
  simp [roadFacilityMayProceed]

example : roadFacilityMayProceed true true false true true = true := by decide
example : roadFacilityMayProceed true false false true true = false := by decide
example : roadFacilityMayProceed true true false false true = false := by decide

/- 原文
第二十八条　城市桥涵应当按照规定用途使用和管理，任何单位或者个人不得擅自占用。确需占用的，应当向市政设施行政主管部门申请，经审批同意，签订临时占用及设施保护协议后，按照规定临时占用。影响道路通行的，还应当征得公安机关交通管理部门的同意。
-/

/- 城市桥涵临时占用。确需临时占用时须经市政设施主管部门同意、签订协议并按规定占用。影响道路通行时还须取得交管同意。 -/
def temporaryBridgeOccupation (needed municipalApproval signedAgreement complies affectsTraffic trafficConsent : Bool) : Bool :=
  needed && municipalApproval && signedAgreement && complies && (!affectsTraffic || trafficConsent)

theorem trafficImpactRequiresTrafficConsent (trafficConsent : Bool) :
    temporaryBridgeOccupation true true true true true trafficConsent = trafficConsent := by
  simp [temporaryBridgeOccupation]

example : temporaryBridgeOccupation true true true true false false = true := by decide
example : temporaryBridgeOccupation true true true true true false = false := by decide
example : temporaryBridgeOccupation true true false true true true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市市政设施管理条例»


/- 《苏州市市政设施管理条例》
苏州市人民代表大会常务委员会 · 索引公布日 2016-05-31，施行日 2016-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市市政设施管理条例».Extra36

/- 原文
第三十六条　城市照明是指由功能照明和景观照明构成的城市户外照明，包括城市道路、桥涵、免费开放公园、公共绿地、住宅区以及其他建（构）筑物等功能照明和景观照明。
城市照明设施是指用于城市照明供配电系统、照明配光系统、控制管理系统的配电室、变压器、配电箱、控制箱、监控器、灯杆、支架、管线、灯具总成、工作井及照明附属设备等。
-/

/- 城市照明定义。城市照明是所列地点的城市户外功能或景观照明，设施包括供配电、配光、控制管理系统设备。 -/
def urbanLightingDefinition36 (urbanOutdoor functionalLighting landscapeLighting listedLocation : Bool) : Bool := urbanOutdoor && (functionalLighting || landscapeLighting) && listedLocation
theorem urbanLightingDefinition36Positive : urbanLightingDefinition36 true false true true = true := rfl
example : urbanLightingDefinition36 true false true true = true := rfl
example : urbanLightingDefinition36 false false true true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市市政设施管理条例».Extra36

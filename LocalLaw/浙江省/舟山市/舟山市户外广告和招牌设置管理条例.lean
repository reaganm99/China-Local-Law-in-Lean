import Std

/- 《舟山市户外广告和招牌设置管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市户外广告和招牌设置管理条例»

/- 原文
第二条　本条例适用于本市城市建成区的户外广告和招牌的设置及其管理工作。
县人民政府所在地镇、中心镇建成区和经济开发区、工业园区等实行城市化管理的区域，县级以上人民政府划定并公布的其他区域的户外广告和招牌的设置及其管理工作，按照本条例执行，但法律、法规另有规定的除外。
-/

/- 第二条，户外广告和招牌设置及管理的地域范围。本市城市建成区直接适用。第二款规定的城市化管理区域及县级以上人民政府划定并公布的其他区域，在法律、法规无另行规定时按本条例执行 -/
def advertisingOrSignRuleApplies
    (urbanBuiltUp urbanizedManagement designatedByCountyOrAbove published otherLawApplies : Bool) :
    Bool :=
  urbanBuiltUp ||
    ((urbanizedManagement || (designatedByCountyOrAbove && published)) && !otherLawApplies)

theorem otherLawBlocksExtendedApplication (managed designated published : Bool) :
    advertisingOrSignRuleApplies false managed designated published true = false := by
  cases managed <;> cases designated <;> cases published <;> decide

example : advertisingOrSignRuleApplies false false true true false = true := by decide
example : advertisingOrSignRuleApplies false false true false false = false := by decide

/- 原文
第十六条　大型户外广告设施设置许可由城市管理行政主管部门统一受理，城乡规划等相关部门并联审批。
申请设置大型户外广告设施的单位和个人，应当向城市管理行政主管部门提出申请，并提交下列材料：
（一）设置申请表；
（二）营业执照或者其他主体资格证明文件；
（三）载体权属证明、载体的所有权人或者管理人书面同意证明；
（四）设置现场的现状图、设计图以及能体现周边景观的彩色效果图；
（五）设施建造、制作说明和安全措施方案；
（六）法律、法规规定的其他材料。
-/

/- 第十六条第二款第一至四项，限申请材料。主体资格可用营业执照或者其他主体资格文件证明。载体权属证明及所有权人或者管理人的书面同意均须提交，另须提交申请表及三种图件 -/
structure OutdoorAdApplicationDocuments where
  form : Bool
  businessLicense : Bool
  otherQualification : Bool
  carrierTitleProof : Bool
  ownerWrittenConsent : Bool
  managerWrittenConsent : Bool
  existingSiteDrawing : Bool
  designDrawing : Bool
  colorRenderingWithSurroundings : Bool

def firstFourApplicationItems (docs : OutdoorAdApplicationDocuments) : Bool :=
  docs.form && (docs.businessLicense || docs.otherQualification) &&
    docs.carrierTitleProof && (docs.ownerWrittenConsent || docs.managerWrittenConsent) &&
    docs.existingSiteDrawing && docs.designDrawing && docs.colorRenderingWithSurroundings

theorem credentialsCannotReplaceTitleProof (docs : OutdoorAdApplicationDocuments) :
    firstFourApplicationItems
      { docs with businessLicense := true, otherQualification := true, carrierTitleProof := false } = false := by
  simp [firstFourApplicationItems]

example : firstFourApplicationItems
    ⟨true, false, true, true, false, true, true, true, true⟩ = true := by decide
example : firstFourApplicationItems
    ⟨true, true, true, true, false, false, true, true, true⟩ = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市户外广告和招牌设置管理条例»


/- 《舟山市户外广告和招牌设置管理条例》
舟山市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市户外广告和招牌设置管理条例».Extra13

/- 原文
第十三条　户外广告设置，应当符合户外广告设置专项规划和户外广告设置技术规范，不得有下列情形：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的，或者妨碍车辆等交通工具及行人通行的；
（三）在国家机关、文物保护单位、风景名胜区等建筑控制地带，或者市、县（区）人民政府禁止设置户外广告的区域设置的；
（四）妨碍生产或者居民正常生活，损害市容市貌或者影响他人对建（构）筑物合法使用的；
（五）超过建（构）筑物限高或者可能危及建（构）筑物安全的；
（六）法律、法规禁止的其他情形。
不得在禁止设置户外广告的区域利用临街玻璃向外发布广告。
-/

/- 户外广告设置条件与临街玻璃禁令。须同时符合专项规划和技术规范，且避开六类禁设情形；禁设区域的临街玻璃对外发布另受禁止 -/
structure OutdoorAdAssessment where
  planningCompliant : Bool
  technicalCompliant : Bool
  usesTrafficFacilityOrSign : Bool
  interferesWithPublicFacilitiesOrPassage : Bool
  prohibitedArea : Bool
  publicOrPrivateInterference : Bool
  exceedsHeightOrThreatensStructure : Bool
  otherwiseProhibited : Bool
def outdoorAdComplies (a : OutdoorAdAssessment) : Bool :=
  a.planningCompliant && a.technicalCompliant &&
    !(a.usesTrafficFacilityOrSign || a.interferesWithPublicFacilitiesOrPassage ||
      a.prohibitedArea || a.publicOrPrivateInterference ||
      a.exceedsHeightOrThreatensStructure || a.otherwiseProhibited)
def outwardGlassAdBanned (prohibitedArea usesStreetFacingGlass publishesOutward : Bool) : Bool :=
  prohibitedArea && usesStreetFacingGlass && publishesOutward
theorem advertisingRestrictionsApply (a : OutdoorAdAssessment) (h : a.prohibitedArea = true) :
    outdoorAdComplies a = false ∧ outwardGlassAdBanned a.prohibitedArea true true = true := by
  simp [outdoorAdComplies, outwardGlassAdBanned, h]
example : outdoorAdComplies ⟨true, true, false, false, false, false, false, false⟩ = true := rfl
example : outdoorAdComplies ⟨true, true, false, false, false, true, false, false⟩ = false := rfl
example : outwardGlassAdBanned false true true = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市户外广告和招牌设置管理条例».Extra13

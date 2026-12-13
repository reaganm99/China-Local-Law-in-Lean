import Std

/- 《运城市关圣文化建筑群保护条例》
运城市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281990755a6c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
-/

namespace LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例»

/- 原文
第七条　关圣文化建筑群保护经费和资金应当专款专用，接受财政、审计等相关部门的监督。
-/

/- 保护经费和资金。保护经费和资金须专款专用，并接受财政、审计等相关部门的监督。 -/
def protectionFundsCompliant (dedicatedUse oversightAccepted : Bool) : Bool :=
  dedicatedUse && oversightAccepted

theorem fundComplianceNeedsBoth (dedicatedUse oversightAccepted : Bool) :
    protectionFundsCompliant dedicatedUse oversightAccepted = true ↔
      dedicatedUse = true ∧ oversightAccepted = true := by
  cases dedicatedUse <;> cases oversightAccepted <;> decide

example : protectionFundsCompliant true true = true := by decide
example : protectionFundsCompliant true false = false := by decide

/- 原文
第十七条　违反本条例第十二条第（一）、（二）、（三）项的规定，由关圣文化建筑群保护管理机构予以制止；违反第（四）项的规定，由关圣文化建筑群保护管理机构予以警告，责令恢复原状，可以处二百元以下的罚款；违反第（五）项的规定，由关圣文化建筑群保护管理机构予以警告，并处二百元以下的罚款。
-/

/- 违反第十二条第四、五项规定的罚款。违反第四项时可以处二百元以下罚款；违反第五项时须并处二百元以下罚款。两项均须警告，第四项还须责令恢复原状。 -/
inductive FineViolation where
  | itemFour
  | itemFive

def compliantSanction (violation : FineViolation) (warning restorationOrder : Bool)
    (fine : Option Nat) : Bool :=
  warning && (match violation with
    | .itemFour => restorationOrder && (match fine with
        | none => true
        | some amount => decide (amount ≤ 200))
    | .itemFive => match fine with
        | none => false
        | some amount => decide (amount ≤ 200))

theorem omittingFineDistinguishesItems (warning restorationOrder : Bool) :
    compliantSanction .itemFour warning restorationOrder none =
      (warning && restorationOrder) ∧
    compliantSanction .itemFive warning restorationOrder none = false := by
  cases warning <;> cases restorationOrder <;> decide

example : compliantSanction .itemFive true false (some 200) = true := by decide
example : compliantSanction .itemFive true false (some 201) = false := by decide

end LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例»


/- 《运城市关圣文化建筑群保护条例》
运城市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281990755a6c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
-/

namespace LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例».Extra5

/- 原文
第五条　市发展与改革、财政、环保、公安及其消防机构、建设、规划、交通运输、水务、国土资源、林业、工商行政管理等有关部门和盐湖区及解州镇人民政府，在各自的职责范围内，依法做好关圣文化建筑群保护的相关工作。
-/

/- 职责范围。所列部门及两级属地政府依法在各自职责范围内办理保护工作。 -/
inductive HeritageAuthority where
  | developmentReform | finance | environment | publicSecurity | fireService
  | construction | planning | transport | water | land | forestry | commerce
  | yanhuGovernment | jiezhouGovernment | other
def heritageDuty (authority : HeritageAuthority) (withinRemit : Bool) : Bool :=
  match authority with
  | .other => false
  | _ => withinRemit
theorem outsideRemitNoDuty (authority : HeritageAuthority) :
    heritageDuty authority false = false := by cases authority <;> rfl
example : heritageDuty .yanhuGovernment true = true := rfl
example : heritageDuty .other true = false := rfl

/- 原文
第八条　解州关帝庙的保护范围：结义园，东至钟楼东5米，西至鼓楼西5米，南至规划结义园南侧围墙外20米，北至解州关帝庙影壁南侧；解州关帝庙，东至万代瞻仰坊以东35米（即解州关帝庙东围墙外侧），西至威震华夏坊以西160米，南端至影壁南侧，北至影壁以北600米（即御花园北围墙外5米），北端东、西宽380米，南端与结义园保护范围相接。总面积约25.33公顷。
解州关帝庙的一类建设控制地带：以保护范围为基准向西160米、向东120米、向北100米、向南520米；
二类建设控制地带：东、南、西侧以解州关帝庙围墙为基准向外各2000米，北侧以御花园北围墙为基准向外1730米。
常平关帝庙的保护范围：东至围墙外12米，西至围墙外12米，南至围墙外46米，北至围墙外50米。总面积约3.12公顷。
常平关帝庙的一类建设控制地带：依保护范围为基准，向东35米，向西50米，向北50米，向南3000米，总面积约9.39公顷；二类建设控制地带：一类建设控制地带外东、西、北均3000米，南同一类建设控制地带，总面积约3868.5公顷。
-/

/- 保护范围及建设控制地带。以东、西、北、南次序记录两庙控制地带界限，区分保护范围、围墙和一类界线等起算基准。 -/
inductive BoundaryOrigin where
  | protectionBoundary | templeWall | gardenNorthWall | firstZoneBoundary | sameAsFirst
  deriving DecidableEq
abbrev BoundaryOffset := BoundaryOrigin × Nat
def jiezhouFirst : List BoundaryOffset :=
  [(.protectionBoundary, 120), (.protectionBoundary, 160),
   (.protectionBoundary, 100), (.protectionBoundary, 520)]
def jiezhouSecond : List BoundaryOffset :=
  [(.templeWall, 2000), (.templeWall, 2000), (.gardenNorthWall, 1730), (.templeWall, 2000)]
def changpingProtection : List BoundaryOffset :=
  [(.templeWall, 12), (.templeWall, 12), (.templeWall, 50), (.templeWall, 46)]
def changpingFirst : List BoundaryOffset :=
  [(.protectionBoundary, 35), (.protectionBoundary, 50),
   (.protectionBoundary, 50), (.protectionBoundary, 3000)]
def changpingSecond : List BoundaryOffset :=
  [(.firstZoneBoundary, 3000), (.firstZoneBoundary, 3000),
   (.firstZoneBoundary, 3000), (.sameAsFirst, 0)]
def jiezhouGardenBoundaries : List String :=
  ["钟楼东5米", "鼓楼西5米", "解州关帝庙影壁南侧", "规划结义园南侧围墙外20米"]
def jiezhouTempleBoundaries : List String :=
  ["万代瞻仰坊东35米", "威震华夏坊西160米", "影壁北600米", "影壁南侧"]
def jiezhouTempleBoundaryReferences : List String :=
  ["解州关帝庙东围墙外侧", "威震华夏坊以西", "御花园北围墙外5米", "接结义园保护范围"]
def jiezhouNorthWidthMetres : Nat := 380
def approximateHeritageAreasSqMetres : List Nat := [253300,31200,93900,38685000]
theorem jiezhouSecondNorthGardenWall : jiezhouSecond[2]? = some (.gardenNorthWall, 1730) := rfl
example : changpingSecond[3]? = some (.sameAsFirst, 0) := rfl
example : changpingProtection[2]? ≠ some (.templeWall, 46) := by decide

/- 原文
第九条　在关圣文化建筑群保护范围内，不得进行建设工程或者爆破、钻探、挖掘等影响建筑物安全的作业。
因特殊情况需要，在关圣文化建筑群保护范围内建设与关圣文化建筑群有关的建筑物、构筑物或者进行爆破、钻探、挖掘等作业的，应当依法办理相关手续。
-/

/- 保护范围内的建设审批。保护范围内工程及影响建筑物安全的作业原则禁止。特殊需要的相关建设和所涉作业仍须依法办理手续。 -/
inductive HeritageWork where
  | relatedConstruction | otherConstruction | safetyAffectingWork | other
inductive WorkDisposition where
  | prohibited | procedureRequired | outsideProvision
  deriving DecidableEq
def heritageWorkDisposition (inProtectionArea specialNeed : Bool)
    (work : HeritageWork) : WorkDisposition :=
  if inProtectionArea then
    match work with
    | .relatedConstruction | .safetyAffectingWork =>
        if specialNeed then .procedureRequired else .prohibited
    | .otherConstruction => .prohibited
    | .other => .outsideProvision
  else .outsideProvision
theorem relatedConstructionRequiresProcedure :
    heritageWorkDisposition true true .relatedConstruction = .procedureRequired := rfl
example : heritageWorkDisposition true false .relatedConstruction = .prohibited := rfl
example : heritageWorkDisposition false true .relatedConstruction ≠ .procedureRequired := by decide

/- 原文
第十一条　在关圣文化建筑群保护范围和建设控制地带内，不得进行燃放孔明灯、排放废水废气废渣、损毁古树名木、栽植未经检疫的树（草）种等影响文物安全和环境的活动。
-/

/- 保护区和建设控制地带内的禁止活动。两类地域内禁止所列影响文物安全和环境的行为。 -/
inductive HeritageZone where
  | protectedArea | constructionControl | outside
inductive HeritageActivity where
  | skyLantern | dischargeWastewater | dischargeWasteGas | dischargeWasteResidue
  | damageOldTree | plantUninspectedSpecies | otherHarmfulActivity | other
def heritageActivityBanned (zone : HeritageZone) (activity : HeritageActivity) : Bool :=
  match zone, activity with
  | .outside, _ | _, .other => false
  | _, _ => true
theorem oldTreeDamageBannedInBothZones :
    (heritageActivityBanned .protectedArea .damageOldTree &&
      heritageActivityBanned .constructionControl .damageOldTree) = true := rfl
example : heritageActivityBanned .constructionControl .dischargeWastewater = true := rfl
example : heritageActivityBanned .outside .damageOldTree = false := rfl

end LocalLaw.«山西省».«运城市».«运城市关圣文化建筑群保护条例».Extra5

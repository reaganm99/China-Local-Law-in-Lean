import Std

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2019-12-25，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市辽代都城州城帝陵遗址保护条例»

/- 原文
第十二条　辽上京遗址、辽中京遗址、祖陵及祖州城、庆陵及庆州城、怀陵及奉陵邑的保护范围以自治区人民政府划定的为准，建设控制地带以自治区人民政府文物主管部门会同城乡规划主管部门划定的为准。
饶州故城址、武安州遗址、高州城址的保护范围和建设控制地带在保护规划批准公布以前，以市人民政府公布的为准。
-/

/- 遗址保护范围和建设控制地带的划定依据。区分自治区划定的五组遗址和保护规划批准公布前依市政府公布的三处遗址。 -/
inductive SiteGroup where
  | regional | municipalInterim

inductive BoundaryKind where
  | protectionArea | constructionControlZone

inductive BoundaryBasis where
  | regionalGovernment | regionalHeritageAndPlanning | municipalPublication
  deriving DecidableEq

def boundaryBasis (planApprovedAndPublished : Bool) :
    SiteGroup → BoundaryKind → Option BoundaryBasis
  | .regional, .protectionArea => some .regionalGovernment
  | .regional, .constructionControlZone => some .regionalHeritageAndPlanning
  | .municipalInterim, _ => if planApprovedAndPublished then none else some .municipalPublication

theorem interimMunicipalBoundaries (kind : BoundaryKind) :
    boundaryBasis false .municipalInterim kind = some .municipalPublication := rfl

example : boundaryBasis false .regional .constructionControlZone =
    some .regionalHeritageAndPlanning := rfl
example : boundaryBasis true .municipalInterim .protectionArea ≠
    some .municipalPublication := by decide

/- 原文
第十四条　辽代都城州城帝陵遗址保护范围内的村庄和与遗址保护无关的单位应当有计划地搬迁，禁止新建、改建、扩建居民住宅和其他与遗址保护无关的建筑；危害遗址本体安全或者破坏遗址历史风貌的现有建筑物构筑物应当依法逐步进行改造、迁移或者拆除。
辽中京遗址的建设控制地带外应当划出一定区域，进行统一规划和建设，用于减少遗址保护范围内生产、生活对遗址本体的危害和破坏。
-/

/- 保护范围内建筑工程禁令。在遗址保护范围内，禁止居民住宅或其他与遗址保护无关建筑的新建、改建或扩建。 -/
inductive BuildingKind where
  | residence | otherUnrelated | otherProtectionRelated

inductive BuildingWork where
  | newConstruction | alteration | extension | routineMaintenance

def barredBuildingWork (inProtectionArea : Bool) (kind : BuildingKind)
    (work : BuildingWork) : Bool :=
  inProtectionArea &&
    (match kind with
    | .residence | .otherUnrelated => true
    | .otherProtectionRelated => false) &&
    (match work with
    | .newConstruction | .alteration | .extension => true
    | .routineMaintenance => false)

theorem residentialWorksProhibited :
    barredBuildingWork true .residence .newConstruction = true ∧
      barredBuildingWork true .residence .alteration = true ∧
      barredBuildingWork true .residence .extension = true := by decide

example : barredBuildingWork true .otherUnrelated .extension = true := rfl
example : barredBuildingWork false .residence .alteration = false := rfl

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市辽代都城州城帝陵遗址保护条例»

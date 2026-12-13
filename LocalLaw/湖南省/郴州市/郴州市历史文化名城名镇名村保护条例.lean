import Std

/- 《郴州市历史文化名城名镇名村保护条例》
郴州市人民代表大会常务委员会 · 索引公布日 2018-12-20，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
-/

namespace LocalLaw.«湖南省».«郴州市».«郴州市历史文化名城名镇名村保护条例»

/- 原文
第十条　申报历史文化名城、名镇、名村，应当具备以下条件：
（一）保存文物特别丰富；
（二）历史建筑集中成片；
（三）保留着传统格局和历史风貌；
（四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响，或者能够集中反映本地区建筑的文化特色、民族特色。
申报历史文化名城的，在所申报的历史文化名城保护范围内应当具有两个以上的历史文化街区。
-/

/- 历史文化名城、名镇、名村申报条件。共同条件包括文物丰富、历史建筑集中、保留传统格局与历史风貌以及符合第四项至少一种情形。名城保护范围内另须有两个以上历史文化街区。 -/
def commonHeritageConditions (richRelics clusteredBuildings traditionalLayout historicAppearance
    formerCenterOrStrategicSite majorEvent regionalDevelopmentImpact regionalBuildingCharacter :
    Bool) : Prop :=
  richRelics = true ∧ clusteredBuildings = true ∧ traditionalLayout = true ∧
    historicAppearance = true ∧
    (formerCenterOrStrategicSite = true ∨ majorEvent = true ∨
      regionalDevelopmentImpact = true ∨ regionalBuildingCharacter = true)

def heritageApplicationMeetsConditions (commonConditions : Prop) (isCity : Bool)
    (districtsWithinProtectionArea : Nat) : Prop :=
  commonConditions ∧ (isCity = true → 2 ≤ districtsWithinProtectionArea)

theorem twoDistrictsSatisfyCityThresholdWhenCoreConditionsHold {commonConditions : Prop}
    (h : commonConditions) : heritageApplicationMeetsConditions commonConditions true 2 :=
  ⟨h, fun _ => by decide⟩

example : heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 2 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide
example : ¬ heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 1 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide

/- 原文
第三十四条　市、县（市、区）人民政府可以组织有关部门依照相关法律、法规采取收购、产权置换等方式，取得非国有历史建筑所有权或者使用权，并通过公开招标等方式，选择符合要求的公民、法人或者其他组织对历史建筑进行利用。
-/

/- 非国有历史建筑依法取得权利后的利用主体选择。政府可依法取得非国有历史建筑的所有权或使用权，通过公开招标等方式选择符合要求的利用主体。 -/
def historicBuildingSelectionAuthorized (lawfulOwnership lawfulUseRight
    selectionMethodCompliant eligibleUser : Bool) : Prop :=
  (lawfulOwnership = true ∨ lawfulUseRight = true) ∧
    selectionMethodCompliant = true ∧ eligibleUser = true

theorem lawfullyAcquiredUseRightCanSupportSelection (lawfulOwnership : Bool) :
    historicBuildingSelectionAuthorized lawfulOwnership true true true :=
  ⟨Or.inr rfl, rfl, rfl⟩

example : historicBuildingSelectionAuthorized true false true true := by
  unfold historicBuildingSelectionAuthorized
  decide
example : ¬ historicBuildingSelectionAuthorized true false true false := by
  unfold historicBuildingSelectionAuthorized
  decide

end LocalLaw.«湖南省».«郴州市».«郴州市历史文化名城名镇名村保护条例»

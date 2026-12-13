import Std

/- 《重庆市历史文化名城名镇名村保护条例》
重庆市人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
-/

namespace LocalLaw.«重庆市».«本级».«重庆市历史文化名城名镇名村保护条例»

/- 原文
第十四条　未被确定为历史文化街区，符合下列条件的区域，可以申报传统风貌区：
（一）彰显传统风貌特征的建筑集中成片，或者传统街巷保存较为完整；
（二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。
-/

/- 传统风貌区申报。未被确定为历史文化街区且体现地方某一历史时期地域文化特点的区域，仍须满足传统建筑集中成片或传统街巷保存较为完整至少一项。 -/
def mayApplyForTraditionalArea
    (historicDistrict clusteredBuildings intactLanes regionalCharacter : Bool) : Bool :=
  !historicDistrict && (clusteredBuildings || intactLanes) && regionalCharacter

theorem mayApplyForTraditionalAreaOfEitherFeature
    {clusteredBuildings intactLanes : Bool}
    (feature : clusteredBuildings = true ∨ intactLanes = true) :
    mayApplyForTraditionalArea false clusteredBuildings intactLanes true = true := by
  rcases feature with h | h <;> simp [mayApplyForTraditionalArea, h]

example : mayApplyForTraditionalArea false false true true = true := by decide
example : mayApplyForTraditionalArea true true true true = false := by decide
example : mayApplyForTraditionalArea false true false false = false := by decide

/- 原文
第十六条　在历史文化名镇、名村、街区，传统风貌区保护范围内，不属于不可移动文物，也未公布为历史建筑的建（构）筑物，符合下列条件之一的，可以认定为传统风貌建筑：
（一）对传统格局和历史风貌的形成具有价值和意义；
（二）具有一定建成历史，能够反映历史风貌和地方特色。
传统风貌建筑通过经批准的保护规划进行认定。
-/

/- 传统风貌建筑认定。保护范围内且不属于不可移动文物、未公布为历史建筑的建（构）筑物，满足所列任一风貌条件时可通过经批准的保护规划认定。 -/
def mayRecognizeTraditionalBuilding
    (inProtectedArea immovableRelic publishedHistoricBuilding
      contributesToCharacter hasHistoricCharacter approvedPlan : Bool) : Bool :=
  inProtectedArea && !immovableRelic && !publishedHistoricBuilding &&
    (contributesToCharacter || hasHistoricCharacter) && approvedPlan

theorem mayRecognizeTraditionalBuildingWithApprovedPlan
    {contributesToCharacter hasHistoricCharacter : Bool}
    (feature : contributesToCharacter = true ∨ hasHistoricCharacter = true) :
    mayRecognizeTraditionalBuilding true false false
      contributesToCharacter hasHistoricCharacter true = true := by
  rcases feature with h | h <;> simp [mayRecognizeTraditionalBuilding, h]

example : mayRecognizeTraditionalBuilding true false false false true true = true := by decide
example : mayRecognizeTraditionalBuilding true true false true true true = false := by decide
example : mayRecognizeTraditionalBuilding true false false true false false = false := by decide

/- 原文
第四十四条　因保护需要，行政机关可以依法变更或者撤回已经生效的行政许可，由此给被许可人造成财产损失的，应当依法予以补偿。
-/

/- 行政许可变更或撤回后的补偿。行政机关因保护需要依法变更或撤回已经生效的行政许可，并因此给被许可人造成财产损失的，应当依法补偿。 -/
def compensationRequired
    (protectionNeed effectivePermit lawfulChange lawfulWithdrawal causedPropertyLoss : Bool) :
    Bool :=
  protectionNeed && effectivePermit && (lawfulChange || lawfulWithdrawal) && causedPropertyLoss

theorem compensationRequiredOfChangeOrWithdrawal
    {lawfulChange lawfulWithdrawal : Bool}
    (action : lawfulChange = true ∨ lawfulWithdrawal = true) :
    compensationRequired true true lawfulChange lawfulWithdrawal true = true := by
  rcases action with h | h <;> simp [compensationRequired, h]

example : compensationRequired true true false true true = true := by decide
example : compensationRequired true true true false false = false := by decide
example : compensationRequired true false true false true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市历史文化名城名镇名村保护条例»

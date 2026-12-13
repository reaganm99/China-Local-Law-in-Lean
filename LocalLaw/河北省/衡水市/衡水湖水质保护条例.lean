import Std

/- 《衡水湖水质保护条例》
衡水市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
-/

namespace LocalLaw.«河北省».«衡水市».«衡水湖水质保护条例»

/- 原文
第十五条　市、县、乡、村建立河长制、湖长制,分级分段分区组织领导本行政区域内衡水湖、入湖引水河道的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作。
乡级及以上河长、湖长负责组织对相应河湖下一级河长、湖长实施考核。
-/

/- 第二款。乡级及以上的河长、湖长组织考核相应河湖的下一级河长、湖长 -/
def organizesLowerLevelAssessment
    (level : Nat) (sameRiverOrLake nextLowerLevel : Bool) : Bool :=
  decide (1 ≤ level) && sameRiverOrLake && nextLowerLevel

theorem assessmentRequiresTownshipOrAbove
    (level : Nat) (sameRiverOrLake nextLowerLevel : Bool)
    (h : organizesLowerLevelAssessment level sameRiverOrLake nextLowerLevel = true) :
    1 ≤ level ∧ sameRiverOrLake = true ∧ nextLowerLevel = true := by
  simpa [organizesLowerLevelAssessment, Bool.and_eq_true, and_assoc] using h

-- 以 0 表示村级，1 表示乡级。
example : organizesLowerLevelAssessment 1 true true = true := by decide
example : organizesLowerLevelAssessment 0 true true = false := by decide
example : organizesLowerLevelAssessment 2 false true = false := by decide

/- 原文
第二十三条　市、有关县和乡镇人民政府应当加强农村人居环境整治，因地制宜开展农村生活垃圾污染治理，推进垃圾处理设施建设，推行户分类、村收集、乡转运、县处理的方式，规范垃圾收运设施运营，提高垃圾无害化处理水平，确保水体不受污染。
-/

/- 农村生活垃圾治理分工。条文推行户分类、村收集、乡转运、县处理的方式 -/
def ruralWasteChain
    (householdSorting villageCollection townshipTransfer countyTreatment : Bool) : Bool :=
  householdSorting && villageCollection && townshipTransfer && countyTreatment

theorem completeWasteChainIncludesTransferAndTreatment
    (householdSorting villageCollection townshipTransfer countyTreatment : Bool)
    (h : ruralWasteChain householdSorting villageCollection townshipTransfer countyTreatment = true) :
    townshipTransfer = true ∧ countyTreatment = true := by
  simp [ruralWasteChain, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : ruralWasteChain true true true true = true := by decide
example : ruralWasteChain true true false true = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水湖水质保护条例»


/- 《衡水湖水质保护条例》
衡水市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
-/

namespace LocalLaw.«河北省».«衡水市».«衡水湖水质保护条例».Extra29

/- 原文
第二十九条　除治安、海事、渔政、抢险、工程等工作船只外，禁止非清洁能源的机动船只进入衡水湖。
-/

/- 衡水湖机动船只准入限制。非清洁能源机动船只进入衡水湖受禁止，条文所指工作船只除外。 -/
def entryProhibited (entering motorized cleanEnergy exemptWorkVessel : Bool) : Bool :=
  entering && motorized && !cleanEnergy && !exemptWorkVessel

theorem ordinaryNonCleanMotorboatEntryProhibited :
    entryProhibited true true false false = true := by decide

example : entryProhibited true true true false = false := by decide
example : entryProhibited true true false true = false := by decide
example : entryProhibited true false false false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水湖水质保护条例».Extra29

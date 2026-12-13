import Std

/- 《铜仁市梵净山保护条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2018-10-12，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市梵净山保护条例»

/- 原文
第一条　为了加强梵净山生态环境、自然资源和生物多样性保护，规范资源利用，促进生态文明建设，根据有关法律、法规的规定，结合实际，制定本条例。
-/

/- 立法目的。列明生态环境、自然资源及生物多样性保护，规范资源利用并促进生态文明建设 -/
inductive RegulatedResourceUseIsPurposeItem where
  | protectEcologicalEnvironment | protectNaturalResources | protectBiodiversity | regulateResourceUse | promoteEcologicalCivilization | generalTourismSubsidy
  deriving DecidableEq

def regulatedResourceUseIsPurposeListed (item : RegulatedResourceUseIsPurposeItem) : Prop :=
  item ∈ ([.protectEcologicalEnvironment, .protectNaturalResources, .protectBiodiversity, .regulateResourceUse, .promoteEcologicalCivilization] : List RegulatedResourceUseIsPurposeItem)

theorem regulatedResourceUseIsPurpose : regulatedResourceUseIsPurposeListed .regulateResourceUse ∧ ¬ regulatedResourceUseIsPurposeListed .generalTourismSubsidy := by
  unfold regulatedResourceUseIsPurposeListed
  decide

example : regulatedResourceUseIsPurposeListed .regulateResourceUse := by unfold regulatedResourceUseIsPurposeListed; decide
example : ¬ regulatedResourceUseIsPurposeListed .generalTourismSubsidy := by unfold regulatedResourceUseIsPurposeListed; decide

/- 原文
第四条　梵净山实行分区保护管理，划分为一级保护区、二级保护区、三级保护区。
一级保护区是指梵净山国家级自然保护区的核心区和缓冲区、印江洋溪省级自然保护区茶元片区的核心区和缓冲区。
二级保护区是指梵净山国家级自然保护区的实验区、印江洋溪省级自然保护区茶元片区的实验区、梵净山---太平河省级风景名胜区凯文村至太平社区沿河一带、印江木黄省级风景名胜区金星村片区。
三级保护区是指除一、二级保护区以外的区域。
-/

/- 分区管理。按原文列明的核心、缓冲、实验及两个指定风景区片区划为一级或二级，余处三级 -/
inductive ProtectionArea where
  | fanjingCore | fanjingBuffer | fanjingExperiment
  | chayuanCore | chayuanBuffer | chayuanExperiment
  | taipingRiverCorridor | jinxingSection | remainingArea

def protectionLevel : ProtectionArea → Nat
  | .fanjingCore | .fanjingBuffer | .chayuanCore | .chayuanBuffer => 1
  | .fanjingExperiment | .chayuanExperiment | .taipingRiverCorridor | .jinxingSection => 2
  | .remainingArea => 3

theorem bothBufferAreasAreLevelOne :
    protectionLevel .fanjingBuffer = 1 ∧ protectionLevel .chayuanBuffer = 1 := by
  decide

example : protectionLevel .jinxingSection = 2 := by decide
example : protectionLevel .remainingArea ≠ 2 := by decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市梵净山保护条例»

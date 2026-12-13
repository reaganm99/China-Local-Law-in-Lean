import Std

/- 《汕尾市海砂资源保护条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2026-10-14，施行日 2026-10-14
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市海砂资源保护条例»

/- 原文
第九条　下列区域不得开采海砂资源：沿海防护林带、海洋自然保护区、海洋特别保护区、重要渔业水域、海滨风景名胜区、海底电缆管道保护区、军事用海区、港口总体规划区以及其它法律、法规规定保护的区域。
-/

/- 明确列举的民用保护区域及其他法定保护区域。若开采地点位于所取列举区域或其他法定保护区域，则不得开采海砂。 -/
structure ProtectedLocation where
  coastalShelterbelt : Bool
  marineNatureReserve : Bool
  specialMarineProtectedArea : Bool
  importantFisheryWaters : Bool
  coastalScenicArea : Bool
  submarineCableOrPipelineProtectionArea : Bool
  portMasterPlanArea : Bool
  otherStatutoryProtectedArea : Bool

def selectedExtractionBar (location : ProtectedLocation) : Bool :=
  location.coastalShelterbelt || location.marineNatureReserve ||
  location.specialMarineProtectedArea || location.importantFisheryWaters ||
  location.coastalScenicArea || location.submarineCableOrPipelineProtectionArea ||
  location.portMasterPlanArea || location.otherStatutoryProtectedArea

theorem importantFisheryWatersBarExtraction (location : ProtectedLocation)
    (protectedWaters : location.importantFisheryWaters = true) :
    selectedExtractionBar location = true := by
  simp [selectedExtractionBar, protectedWaters]

example : selectedExtractionBar ⟨false, false, false, false, false, false, false, true⟩ = true := by decide
example : selectedExtractionBar ⟨false, false, false, false, false, false, false, false⟩ = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市海砂资源保护条例»

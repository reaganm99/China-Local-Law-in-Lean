import Std

/- 《宿迁市工业固体废物污染环境防治条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市工业固体废物污染环境防治条例»

/- 原文
第十六条　利用、处置工业固体废物的单位，应当对拟接收的工业固体废物设置接收条件，接收前根据接收条件和委托合同对工业固体废物的种类、特性、数量等相关信息进行核验，不符合接收条件、合同约定的不得接收。
利用、处置工业危险废物的单位，核验时还应当对工业危险废物进行危险特性分析。
-/

/- 接收前核验。核验拟接收废物是否同时满足接收条件和合同约定，工业危险废物还须进行危险特性分析 -/
def receptionBlocked (meetsReceptionConditions meetsContract : Bool) : Bool :=
  !meetsReceptionConditions || !meetsContract

def preAcceptanceVerificationComplete
    (informationVerified industrialHazardous hazardCharacteristicsAnalyzed : Bool) : Bool :=
  informationVerified && (!industrialHazardous || hazardCharacteristicsAnalyzed)

theorem receptionBlockedOnMismatch (conditions contract : Bool) :
    receptionBlocked conditions contract = true ↔
      conditions = false ∨ contract = false := by
  cases conditions <;> cases contract <;> decide

example : receptionBlocked true false = true ∧
    preAcceptanceVerificationComplete true true true = true := by decide

example : receptionBlocked true true = false ∧
    preAcceptanceVerificationComplete true true false = false := by decide

/- 原文
第二十六条　具备下列情形之一的单位，市生态环境主管部门应当将其列为环境风险重点管控单位：
（一）年产生工业危险废物一百吨以上；
（二）具有工业危险废物自行利用处置设施；
（三）持有危险废物经营许可证；
（四）三年内发生较大及以上工业危险废物突发环境事件；
（五）其他依法需要列为环境风险重点管控单位。
对前款规定的环境风险重点管控单位，生态环境主管部门可以通过增加检查频次、开展现场检查等方式，加强监督检查。
-/

/- 重点管控单位列入标准。市生态环境主管部门遇五类情形之一即应列入，年产量标准为一百吨及以上 -/
def mustListForEnvironmentalRisk (annualHazardousWasteTonnes : Rat)
    (hasOwnTreatmentFacilities hasHazardousWastePermit
      hadQualifyingIncidentWithinThreeYears otherwiseRequiredByLaw : Bool) : Bool :=
  decide (100 ≤ annualHazardousWasteTonnes) || hasOwnTreatmentFacilities ||
    hasHazardousWastePermit || hadQualifyingIncidentWithinThreeYears ||
    otherwiseRequiredByLaw

theorem riskListingAtOneHundredTonnes
    (ownFacilities permit recentIncident otherGround : Bool) :
    mustListForEnvironmentalRisk 100 ownFacilities permit recentIncident otherGround =
      true := by
  rfl

example : mustListForEnvironmentalRisk 100 false false false false = true := by decide
example : mustListForEnvironmentalRisk 99 false false false false = false := by decide
example : mustListForEnvironmentalRisk 0 false true false false = true := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市工业固体废物污染环境防治条例»


/- 《宿迁市工业固体废物污染环境防治条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市工业固体废物污染环境防治条例».Extra11

/- 原文
第十一条　在生态保护红线区域、永久基本农田集中区域、大运河宿迁段核心监控区和其他需要特别保护的区域，禁止建设工业固体废物集中贮存、利用、处置的设施、场所。
-/

/- 工业固体废物集中设施和场所的选址限制。四类特别保护区域内禁止建设工业固体废物集中贮存、利用或处置设施、场所。 -/
def constructionProhibited
    (centralIndustrialWasteSite inEcologicalRedline inConcentratedPermanentFarmland
      inCanalCoreZone inOtherSpecialProtectionZone : Bool) : Bool :=
  centralIndustrialWasteSite &&
    (inEcologicalRedline || inConcentratedPermanentFarmland ||
      inCanalCoreZone || inOtherSpecialProtectionZone)

theorem canalCoreZoneConstructionProhibited :
    constructionProhibited true false false true false = true := by decide

example : constructionProhibited true false true false false = true := by decide
example : constructionProhibited true false false false false = false := by decide
example : constructionProhibited false true true true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市工业固体废物污染环境防治条例».Extra11

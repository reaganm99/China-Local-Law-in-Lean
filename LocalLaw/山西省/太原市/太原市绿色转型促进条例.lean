import Std

/- 《太原市绿色转型促进条例》
太原市人民代表大会常务委员会 · 施行日 2009-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
-/

namespace LocalLaw.«山西省».«太原市».«太原市绿色转型促进条例»

/- 原文
第二十一条　实行主体功能区制度。依据生态环境承载力评价报告，确定优化开发区、重点开发区、限制开发区、禁止开发区，按照功能区划要求，制定功能区内经济社会发展规划及区域开发建设规划。对不符合生态环境承载力、功能区划要求的污染企业实施淘汰或者异地搬迁改造；对重要水资源涵养区、水土保护重点预防区等重要生态功能区的生态系统进行保护与修复。
-/

/- 污染企业的处置。对经判定不符合生态环境承载力、功能区划要求的污染企业实施淘汰或者异地搬迁改造 -/
def meetsEnterpriseDispositionRule
    (pollutingEnterprise requirementsNotMet phasedOut relocatedAndUpgraded : Bool) : Bool :=
  !(pollutingEnterprise && requirementsNotMet) || phasedOut || relocatedAndUpgraded

theorem noMeasureFailsWhenRequired (phasedOut relocatedAndUpgraded : Bool) :
    meetsEnterpriseDispositionRule true true phasedOut relocatedAndUpgraded =
      (phasedOut || relocatedAndUpgraded) := by
  rfl

example : meetsEnterpriseDispositionRule true true false false = false := by decide
example : meetsEnterpriseDispositionRule true true true false = true := by decide
example : meetsEnterpriseDispositionRule true true false true = true := by decide

/- 原文
第二十四条　营业性炉灶、茶（浴）炉、土小锅炉以及产热量在规定标准以下的锅炉禁止燃用原煤，推广使用太阳能、天然气、煤气、液化气、型煤等清洁能源。
在农村积极推广使用沼气。
-/

/- 禁止燃用原煤。营业性炉灶、茶浴炉、土小锅炉以及产热量在规定标准以下的锅炉禁止燃用原煤 -/
inductive HeatingAppliance where
  | commercialStove
  | teaOrBathFurnace
  | smallTraditionalBoiler
  | otherBoiler (heatBelowSpecifiedStandard : Bool)
  | other

def subjectToRawCoalBan : HeatingAppliance → Bool
  | .commercialStove | .teaOrBathFurnace | .smallTraditionalBoiler => true
  | .otherBoiler below => below
  | .other => false

def violatesRawCoalBan (appliance : HeatingAppliance) (burnsRawCoal : Bool) : Bool :=
  subjectToRawCoalBan appliance && burnsRawCoal

theorem belowStandardCoalBoilerProhibited (burnsRawCoal : Bool) :
    violatesRawCoalBan (.otherBoiler true) burnsRawCoal = burnsRawCoal := by
  rfl

example : violatesRawCoalBan (.otherBoiler true) true = true := by decide
example : violatesRawCoalBan (.otherBoiler false) true = false := by decide
example : violatesRawCoalBan .commercialStove false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市绿色转型促进条例»


/- 《太原市绿色转型促进条例》
太原市人民代表大会常务委员会 · 施行日 2009-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
-/

namespace LocalLaw.«山西省».«太原市».«太原市绿色转型促进条例».Extra25

/- 原文
第二十五条　对建筑、开采矿、物流、发电、煤焦、冶炼、水泥、电石等容易产生粉尘、噪声的行业，执行扬尘、粉尘、噪声污染排放标准及控制污染的操作规程。
-/

/- 全文。所列易扬尘粉尘噪声行业应遵守排放标准和控制规程。 -/
def pollutingIndustryStandards25 (enumeratedDustOrNoiseIndustry followsDustStandard followsNoiseStandard followsControlProcedures : Bool) : Bool := enumeratedDustOrNoiseIndustry && followsDustStandard && followsNoiseStandard && followsControlProcedures
theorem pollutingIndustryStandards25Positive : pollutingIndustryStandards25 true true true true = true := rfl
example : pollutingIndustryStandards25 true true true true = true := rfl
example : pollutingIndustryStandards25 true true true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市绿色转型促进条例».Extra25

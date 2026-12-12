import Std

/- 《浙江省石油天然气管道建设和保护条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
-/

namespace LocalLaw.«浙江省».«本级».«浙江省石油天然气管道建设和保护条例»

/- 原文
第二条　本省行政区域内输送石油、天然气的管道以及管道附属设施（以下统称管道）的建设和保护，适用本条例。
海上管道、城镇燃气管道和炼油、化工等企业厂区内管道的建设和保护，不适用本条例。
-/

/- 第二条适用范围与例外。适用本省行政区域内石油、天然气输送管道及其附属设施的建设和保护，排除海上管道、城镇燃气管道及炼油、化工等企业厂区内管道。 -/
def pipelineConstructionProtectionCovered
    (inProvince qualifyingPipelineOrFacility offshore urbanGas enterpriseSite : Bool) :
    Bool :=
  inProvince && qualifyingPipelineOrFacility && !(offshore || urbanGas || enterpriseSite)

theorem eachPipelineExclusionOverridesTerritorialScope
    (offshore urbanGas enterpriseSite : Bool)
    (excluded : (offshore || urbanGas || enterpriseSite) = true) :
    pipelineConstructionProtectionCovered true true offshore urbanGas enterpriseSite = false := by
  simp [pipelineConstructionProtectionCovered, excluded]

example : pipelineConstructionProtectionCovered true true false false false = true := by decide
example : pipelineConstructionProtectionCovered true true false true false = false := by decide
example : pipelineConstructionProtectionCovered false true false false false = false := by decide

/- 原文
第十六条　签订临时用地合同前，管道企业应当将合同内容向土地使用权人、物的所有权人等权利人公示，并书面告知权利人有遵守本条例第三十一条第二项、第三项和第五项规定的义务。
禁止任何单位或者个人截留、挪用、私分或者拖欠临时用地的相关补偿费。
-/

/- 第十六条第一款临时用地合同签订前的义务。管道企业签约前应向土地使用权人、物的所有权人等权利人公示合同内容，并书面告知相关法定义务。 -/
def temporaryLandContractDutiesMet
    (contentsDisclosedToRightHoldersBeforeSigning
      writtenDutiesNotifiedToRightHoldersBeforeSigning : Bool) : Bool :=
  contentsDisclosedToRightHoldersBeforeSigning &&
    writtenDutiesNotifiedToRightHoldersBeforeSigning

theorem writtenNoticeDoesNotReplaceContractDisclosure
    (writtenNotice : Bool) :
    temporaryLandContractDutiesMet false writtenNotice = false := rfl

example : temporaryLandContractDutiesMet true true = true := by decide
example : temporaryLandContractDutiesMet true false = false := by decide
example : temporaryLandContractDutiesMet false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省石油天然气管道建设和保护条例»

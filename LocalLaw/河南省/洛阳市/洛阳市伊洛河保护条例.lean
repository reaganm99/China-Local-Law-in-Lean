import Std

/- 《洛阳市伊洛河保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市伊洛河保护条例»

/- 原文
第三十三条　露天矿山企业开采矿产资源应当按照有关技术规范、规程等，对含有毒有害水污染物的废水进行分类收集、处理；对尾矿、废石等固体废物的集中收集、贮存场所，根据实际采取必要的防渗措施，防止污染土壤、水体。
-/

/- 行政义务。矿山企业按规范对有害废水分类收集处理并对固废集中场所采取适当污染防治措施。 -/
def openMinePollutionDuty33 (openPitOperator mineralExtraction toxicWastewaterManaged solidWasteSiteSafeguarded : Bool) : Bool := openPitOperator && mineralExtraction && (toxicWastewaterManaged || solidWasteSiteSafeguarded)
theorem openMinePollutionDuty33Positive : openMinePollutionDuty33 true true false true = true := rfl
example : openMinePollutionDuty33 true true false true = true := rfl
example : openMinePollutionDuty33 false true false true = false := rfl

end LocalLaw.«河南省».«洛阳市».«洛阳市伊洛河保护条例»

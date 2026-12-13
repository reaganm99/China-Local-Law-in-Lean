import Std

/- 《辽宁省建设工程质量条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-05-29
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省建设工程质量条例»

/- 原文
第九条　建设单位（含房屋开发单位）应当根据工程的特点和技术要求，与具备资质的总承包人订立建设工程合同，或者与资质等级相应的勘察、设计、施工、监理等单位分别签订合同，在合同中明确各方的质量责任。
-/

/- 建设工程合同。总承包合同和分别签订合同是两种路径，均须明确各方质量责任。 -/
def constructionContractComplies
    (fitsProject qualifiedGeneral correspondingSeparate explicitQualityResponsibilities : Bool) : Bool :=
  fitsProject && (qualifiedGeneral || correspondingSeparate) && explicitQualityResponsibilities

theorem qualityResponsibilitiesNecessary (fitsProject qualifiedGeneral correspondingSeparate : Bool) :
    constructionContractComplies fitsProject qualifiedGeneral correspondingSeparate false = false := by
  simp [constructionContractComplies]

example : constructionContractComplies true false true true = true := by decide
example : constructionContractComplies true true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省建设工程质量条例»

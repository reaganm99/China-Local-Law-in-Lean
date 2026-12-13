import Std

/- 《呼伦贝尔市电梯安全管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市电梯安全管理条例»

/- 原文
第九条　电梯生产单位应当依法取得特种设备生产许可，电梯生产应当符合安全技术规范及相关标准的要求。
-/

/- 生产单位许可与生产合规的分别核对。以适用第九条的生产单位及其生产事项为前提，分别核对特种设备生产许可、安全技术规范及相关标准的外部核验结果。 -/
def productionRecords (licensed meetsNorms meetsStandards : Bool) : Bool :=
  licensed && meetsNorms && meetsStandards

theorem licenceAndConformity (norms standards : Bool) :
    productionRecords true norms standards = true ↔ norms = true ∧ standards = true := by
  simp [productionRecords]

example : productionRecords true true true = true := rfl
example : productionRecords false true true = false := rfl
example : productionRecords true false true = false := rfl
example : productionRecords true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市电梯安全管理条例»

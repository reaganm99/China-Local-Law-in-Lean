import Std

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法»

/- 原文
第十八条　国家规定应当进行包装销售的农产品，必须包装销售；包装的农产品拆包销售的，可以不再另行包装。
-/

/- 农产品销售包装义务及拆包例外。国家规定应当包装销售的农产品须包装销售；包装农产品拆包销售可免另行包装。 -/
def salePackagingCompliant
    (packagingMandated soldAfterUnpacking soldPackaged : Bool) : Prop :=
  packagingMandated = false ∨ soldAfterUnpacking = true ∨ soldPackaged = true

theorem unpackagedSaleWhenPackagingMandated (soldAfterUnpacking : Bool) :
    salePackagingCompliant true soldAfterUnpacking false ↔ soldAfterUnpacking = true := by
  simp [salePackagingCompliant]

example : salePackagingCompliant true true false := by
  unfold salePackagingCompliant
  decide

example : ¬ salePackagingCompliant true false false := by
  unfold salePackagingCompliant
  decide

/- 原文
第二十三条　农产品销售企业应当建立销售记录，如实记载销售的农产品品名、产地、数量、销售时间、流向等相关情况。销售记录保存期限不得少于二年。
-/

/- 农产品销售企业的记录内容和保存期限。建立销售记录，如实记载品名、产地、数量、销售时间、流向等相关情况，且保存至少二年。 -/
def salesRecordCompliant (established accurateAndComplete : Bool)
    (retentionYears : Nat) : Prop :=
  established = true ∧ accurateAndComplete = true ∧ 2 ≤ retentionYears

theorem completeSalesRecordMeetsTwoYearMinimum (years : Nat)
    (retained : 2 ≤ years) : salesRecordCompliant true true years :=
  ⟨rfl, rfl, retained⟩

example : salesRecordCompliant true true 2 := by
  unfold salesRecordCompliant
  decide

example : ¬ salesRecordCompliant true true 1 := by
  unfold salesRecordCompliant
  decide

example : ¬ salesRecordCompliant true false 3 := by
  unfold salesRecordCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法»

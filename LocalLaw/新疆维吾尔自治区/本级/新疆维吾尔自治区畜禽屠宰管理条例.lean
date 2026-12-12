import Std

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区畜禽屠宰管理条例»

/- 原文
第十二条　屠宰场所迁址新建、原址重建的，应当重新申请办理畜禽定点屠宰证书。
屠宰场所名称、法定代表人（负责人）发生变更的，应当在市场监督管理部门变更登记手续后的十五个工作日内，向原发证机关申请办理变更畜禽定点屠宰证书。
-/

/- 证书变更申请的期限。名称或法定代表人（负责人）变更的，在市场监督管理部门办理变更登记后十五个工作日内向原发证机关申请变更证书。 -/
def changeApplicationCompliant (nameChanged representativeChanged originalIssuer : Bool)
    (workdays : Nat) : Prop :=
  (nameChanged = true ∨ representativeChanged = true) →
    originalIssuer = true ∧ workdays ≤ 15

theorem lateOrWrongIssuerFailsChangeApplication
    {nameChanged representativeChanged originalIssuer : Bool} {workdays : Nat}
    (changed : nameChanged = true ∨ representativeChanged = true)
    (defect : 15 < workdays ∨ originalIssuer = false) :
    ¬ changeApplicationCompliant nameChanged representativeChanged originalIssuer workdays := by
  intro compliant
  obtain ⟨issuer, deadline⟩ := compliant changed
  rcases defect with late | wrong
  · exact (Nat.not_lt_of_ge deadline) late
  · rw [wrong] at issuer
    contradiction

example : changeApplicationCompliant true false true 15 := by
  unfold changeApplicationCompliant
  decide

example : ¬ changeApplicationCompliant false true true 16 := by
  unfold changeApplicationCompliant
  decide

/- 原文
第三十七条　小型屠宰场点超出所在地州、市（地）人民政府（行政公署）规定的销售范围销售畜禽产品的，由县级以上人民政府农业农村主管部门责令限期改正；逾期不改正的，处五千元以上一万元以下的罚款。
-/

/- 超规定销售范围且逾期不改的罚款幅度。小型场点超出规定销售范围并在责令限期改正后逾期不改的，罚款五千元至一万元，含两端。 -/
def salesFineWithinArticle (smallSite outsideRange uncorrectedAfterDeadline : Bool)
    (yuan : Nat) : Prop :=
  smallSite = true ∧ outsideRange = true ∧ uncorrectedAfterDeadline = true ∧
    5000 ≤ yuan ∧ yuan ≤ 10000

theorem salesFineHasLowerBound
    {smallSite outsideRange uncorrectedAfterDeadline : Bool} {yuan : Nat}
    (fine : salesFineWithinArticle smallSite outsideRange uncorrectedAfterDeadline yuan) :
    5000 ≤ yuan :=
  fine.2.2.2.1

example : salesFineWithinArticle true true true 10000 := by
  unfold salesFineWithinArticle
  decide

example : ¬ salesFineWithinArticle true true false 5000 := by
  unfold salesFineWithinArticle
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区畜禽屠宰管理条例»

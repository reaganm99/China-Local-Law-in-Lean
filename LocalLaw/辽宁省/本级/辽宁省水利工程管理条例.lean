import Std

/- 《辽宁省水利工程管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省水利工程管理条例»

/- 原文
第十一条　  水利工程施工单位应当按照工程设计图纸和施工技术标准等进行施工，不得擅自修改工程设计，不得偷工减料、以次充好。
-/

/- 水利工程施工。须按工程设计图纸和施工技术标准施工，且不得擅改设计、偷工减料或以次充好。 -/
def constructionComplies (drawings standards unauthorizedChange cornerCutting inferiorMaterials : Bool) : Bool :=
  drawings && standards && !unauthorizedChange && !cornerCutting && !inferiorMaterials

theorem prohibitedConstructionFails (drawings standards unauthorizedChange cornerCutting inferiorMaterials : Bool)
    (h : unauthorizedChange || cornerCutting || inferiorMaterials) :
    constructionComplies drawings standards unauthorizedChange cornerCutting inferiorMaterials = false := by
  cases unauthorizedChange <;> cases cornerCutting <;> cases inferiorMaterials <;> simp_all [constructionComplies]

example : constructionComplies true true false false false = true := by decide
example : constructionComplies true true false false true = false := by decide

/- 原文
第三十九条　 违反本条例规定，施工单位在施工中偷工减料的，或者不按照工程设计图纸或者施工技术标准施工的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
-/

/- 施工违法的罚款区间。偷工减料或不按设计图纸或施工技术标准施工时，罚款为合同价款的百分之二至百分之四。 -/
def constructionFine (cornerCutting followsDrawings followsStandards : Bool) (contract fine : Nat) : Prop :=
  (cornerCutting = true ∨ followsDrawings = false ∨ followsStandards = false) ∧
    2 * contract ≤ 100 * fine ∧ 100 * fine ≤ 4 * contract

theorem fineWithinContractRange {cut drawings standards : Bool} {contract fine : Nat}
    (h : constructionFine cut drawings standards contract fine) :
    2 * contract ≤ 100 * fine ∧ 100 * fine ≤ 4 * contract := h.2

example : constructionFine false false true 1000 20 := by unfold constructionFine; decide
example : ¬ constructionFine true true true 1000 41 := by unfold constructionFine; decide

end LocalLaw.«辽宁省».«本级».«辽宁省水利工程管理条例»

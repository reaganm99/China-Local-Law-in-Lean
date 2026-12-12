import Std

/- 《南通市建筑垃圾管理条例》
南通市人民代表大会常务委员会 · 索引公布日 2026-10-20，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
-/

namespace LocalLaw.«江苏省».«南通市».«南通市建筑垃圾管理条例»

/- 原文
第八条　建设单位应当承担建筑垃圾污染防治费用，按照规定将建筑垃圾污染防治费用列入工程造价。
建设工程的建设单位在工程招标或者发包时，应当明确施工单位对施工现场建筑垃圾排放和分类管理的具体要求，在施工合同中明确施工单位的建筑垃圾污染防治责任。
拆除工程的建设单位应当将拆除工程发包给具有相应资质的施工单位，并按照前款规定，督促施工单位落实建筑垃圾污染防治责任。
-/

/- 第三款。拆除工程的发包对象须具备相应资质，建设单位须督促落实污染防治责任 -/
def DemolitionAwardComplies (contractorQualified oversightPerformed : Bool) : Prop :=
  contractorQualified = true ∧ oversightPerformed = true

theorem demolitionAwardRequirements {qualified oversight : Bool}
    (h : DemolitionAwardComplies qualified oversight) :
    qualified = true ∧ oversight = true := h

example : DemolitionAwardComplies true true := by
  unfold DemolitionAwardComplies
  decide
example : ¬ DemolitionAwardComplies true false := by
  unfold DemolitionAwardComplies
  decide

/- 原文
第十条　施工单位或者运输单位应当在依法设置的建筑垃圾贮存、利用、处置场所或者批准的受纳地点处理建筑垃圾，并签订消纳合同。
-/

/- 施工单位或运输单位处理建筑垃圾。依法设置的贮存、利用、处置场所与批准的受纳地点是可选地点，且须签订消纳合同 -/
def ConstructionWasteDisposalComplies
    (lawfullyEstablishedSite approvedReceivingSite disposalContract : Bool) : Prop :=
  (lawfullyEstablishedSite = true ∨ approvedReceivingSite = true) ∧ disposalContract = true

theorem disposalRequiresContract (established approved : Bool) :
    ¬ ConstructionWasteDisposalComplies established approved false := by
  intro h
  cases h.2

example : ConstructionWasteDisposalComplies false true true := by
  unfold ConstructionWasteDisposalComplies
  decide
example : ¬ ConstructionWasteDisposalComplies true false false := by
  unfold ConstructionWasteDisposalComplies
  decide
example : ¬ ConstructionWasteDisposalComplies false false true := by
  unfold ConstructionWasteDisposalComplies
  decide

end LocalLaw.«江苏省».«南通市».«南通市建筑垃圾管理条例»

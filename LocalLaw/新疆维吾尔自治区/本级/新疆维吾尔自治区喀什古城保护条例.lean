import Std

/- 《新疆维吾尔自治区喀什古城保护条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区喀什古城保护条例»

/- 原文
第八条　喀什市人民政府应当组织有关部门依法编制喀什古城保护规划。
编制或者修改涉及喀什古城保护范围的各类规划，应当相互协调，并符合国土空间规划。
编制保护规划应当征求专家和公众的意见，依法报经批准后公布实施。
-/

/- 喀什古城保护规划编制和公布。编制时征求专家及公众意见，并在依法获批后公布实施 -/
def planPublicationReady (experts publicConsulted approved : Bool) : Bool :=
  experts && publicConsulted && approved

theorem planPublicationConditions (experts publicConsulted approved : Bool)
    (ready : planPublicationReady experts publicConsulted approved = true) :
    experts = true ∧ publicConsulted = true ∧ approved = true := by
  cases experts <;> cases publicConsulted <;> cases approved <;> simp_all [planPublicationReady]

example : planPublicationReady true true true = true := by decide
example : planPublicationReady true false true = false := by decide

/- 原文
第二十七条　喀什古城保护范围内开展营业性演出，有关组织和个人应当依法向喀什市文化和旅游主管部门提出申请，经批准后方可进行，并接受喀什古城保护管理机构的指导和监督。
-/

/- 在喀什古城保护范围内开展营业性演出。依法向市文旅主管部门申请，获批后方可开展，并接受保护管理机构指导和监督 -/
def performanceComplies (applied approved guided supervised : Bool) : Bool :=
  applied && approved && guided && supervised

theorem performanceApprovalAndOversight (applied approved guided supervised : Bool)
    (compliant : performanceComplies applied approved guided supervised = true) :
    approved = true ∧ supervised = true := by
  cases applied <;> cases approved <;> cases guided <;> cases supervised <;>
    simp_all [performanceComplies]

example : performanceComplies true true true true = true := by decide
example : performanceComplies true false true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区喀什古城保护条例»

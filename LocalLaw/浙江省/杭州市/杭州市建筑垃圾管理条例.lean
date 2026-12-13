import Std

/- 《杭州市建筑垃圾管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市建筑垃圾管理条例»

/- 原文
第十三条　建设单位应当按照下列规定规范工程建设管理：
（一）将建筑垃圾减量目标、分类利用处置和管理措施纳入工程设计、施工、监理招标文件或者合同文本，并督促设计单位、施工单位、监理单位具体落实；
（二）将建筑垃圾减量化措施所需费用、建筑垃圾运输和利用处置费用纳入工程投资概预算，并在工程量清单中分别单独列项；
（三）法律、法规的其他规定。
-/

/- 第十三条第一项。招标文件或合同文本应纳入三类建筑垃圾措施，且建设单位应督促三个参与单位落实 -/
def constructionDocumentation (inTender inContract designFollowUp constructionFollowUp supervisionFollowUp : Bool) : Bool :=
  (inTender || inContract) && designFollowUp && constructionFollowUp && supervisionFollowUp

theorem contractAndAllFollowUp (inTender : Bool) :
    constructionDocumentation inTender true true true true = true := by
  cases inTender <;> rfl

example : constructionDocumentation true false true true true = true := by decide
example : constructionDocumentation false true true true false = false := by decide
example : constructionDocumentation false false true true true = false := by decide

/- 原文
第三十二条　建筑垃圾处置前应当按照下列规定先行利用：
（一）工程渣土，分类用于土方平衡、林业用土、环境治理、路基填垫、山体修复、堆坡造景、绿地覆土等；
（二）工程泥浆，按照技术规范固化处理后参照工程渣土进行利用或者综合利用；
（三）工程垃圾、拆除垃圾和装修垃圾，按照技术规范进行综合利用。
-/

/- 第三十二条第二项。工程泥浆可依技术规范固化后参照工程渣土利用，或综合利用 -/
def slurryUtilization (standardSolidification soilUse comprehensiveUse : Bool) : Bool :=
  (standardSolidification && soilUse) || comprehensiveUse

theorem slurryWithoutEitherRoute (standardSolidification : Bool) :
    slurryUtilization standardSolidification false false = false := by
  cases standardSolidification <;> rfl

example : slurryUtilization true true false = true := by decide
example : slurryUtilization false false true = true := by decide
example : slurryUtilization false true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市建筑垃圾管理条例»


/- 《杭州市建筑垃圾管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市建筑垃圾管理条例».Extra3

/- 原文
第三条　建筑垃圾管理遵循减量化、资源化、无害化和“谁产生、谁负责、谁付费”的原则，实行统筹协调、属地负责、分类处理、全程监管的管理体系。
-/

/- 建筑垃圾管理原则与体系。列明减量化、资源化、无害化及产生者负责和付费原则，以及统筹协调、属地负责、分类处理、全程监管的管理体系 -/
def alignsWithWasteManagementPrinciples
    (reduction recovery harmlessTreatment generatorResponsible generatorPays : Bool) : Bool :=
  reduction && recovery && harmlessTreatment && generatorResponsible && generatorPays

def hasWasteManagementSystem
    (coordination localResponsibility classifiedProcessing oversightThroughout : Bool) : Bool :=
  coordination && localResponsibility && classifiedProcessing && oversightThroughout

theorem generatorResponsibilityRequired (reduction recovery harmlessTreatment : Bool) :
    alignsWithWasteManagementPrinciples reduction recovery harmlessTreatment false true = false := by
  simp [alignsWithWasteManagementPrinciples]

example : alignsWithWasteManagementPrinciples true true true true true = true := by decide
example : alignsWithWasteManagementPrinciples true true true true false = false := by decide
example : hasWasteManagementSystem true true true true = true := by decide
example : hasWasteManagementSystem true true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市建筑垃圾管理条例».Extra3

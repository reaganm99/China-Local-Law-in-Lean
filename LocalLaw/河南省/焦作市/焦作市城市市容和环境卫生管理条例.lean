import Std

/- 《焦作市城市市容和环境卫生管理条例》
焦作市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与的原则。
-/

/- 管理原则。列举城市市容和环境卫生管理四项原则。 -/
inductive Principle where
  | unifiedLeadership | tieredResponsibility | territorialManagement | participation | other
def managementPrinciple : Principle → Bool
  | .other => false
  | _ => true
theorem tiered_responsibility_principle : managementPrinciple .tieredResponsibility = true := by rfl
example : managementPrinciple .territorialManagement = true := by decide
example : managementPrinciple .other = false := by decide

/- 原文
第十一条　责任主体应当履行下列责任：
（一）保持城市市容整洁和环境卫生清洁。对责任区内发生的违规摆摊、堆放、搭建、开挖、挂晒、刻画、张贴、设置广告牌匾，随地吐痰、便溺，随意丢弃废弃物，随意倾倒污水、泔水等损害城市市容和环境卫生的行为，应当予以劝阻，对不听劝阻的，应当及时向市容环境卫生行政主管部门报告；
（二）按照规定设置环境卫生设施，并保持其整洁、完好；
（三）遇有降雪、结冰、积水等，应当及时清除；
（四）市容环境卫生行政主管部门依法确定的其他责任。
-/

/- 劝阻后的报告。责任主体应及时报告责任区内损害市容环境卫生且不听劝阻的行为。 -/
def reportAfterWarning (coveredViolation inResponsibleArea warningIgnored : Bool) : Bool :=
  coveredViolation && inResponsibleArea && warningIgnored
theorem reportAfterWarning_requires_coveredViolation (inResponsibleArea warningIgnored : Bool) : reportAfterWarning false inResponsibleArea warningIgnored = false := by
  rfl
example : reportAfterWarning true true true = true := by decide
example : reportAfterWarning true true false = false := by decide

/- 原文
第十九条　市、县（市）自然资源和规划部门应当会同市容环境卫生、公安机关交通管理等部门，根据国土空间总体规划，结合停车需求状况，编制停车设施专项规划，报同级人民政府批准后实施。
-/

/- 停车设施专项规划实施。停车设施专项规划报同级人民政府批准后实施。 -/
def parkingPlanImplementation (sameLevelApproval parkingFacilitySpecialPlan : Bool) : Bool :=
  sameLevelApproval && parkingFacilitySpecialPlan
theorem parkingPlanImplementation_requires_sameLevelApproval (parkingFacilitySpecialPlan : Bool) : parkingPlanImplementation false parkingFacilitySpecialPlan = false := by
  rfl
example : parkingPlanImplementation true true = true := by decide
example : parkingPlanImplementation false true = false := by decide

/- 原文
第三十七条　工业垃圾、医疗卫生垃圾及其他废弃的易燃、易爆、剧毒、放射性物品，应当按照国家有关规定处置，不得混入生活垃圾收集站和垃圾消纳场所。
-/

/- 分类收集禁令。工业垃圾不得混入生活垃圾收集站和垃圾消纳场所。 -/
def industrialWasteMixingProhibited (industrialWaste domesticWasteSite : Bool) : Bool :=
  industrialWaste && domesticWasteSite
theorem industrialWasteMixingProhibited_requires_industrialWaste (domesticWasteSite : Bool) : industrialWasteMixingProhibited false domesticWasteSite = false := by
  rfl
example : industrialWasteMixingProhibited true true = true := by decide
example : industrialWasteMixingProhibited true false = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市城市市容和环境卫生管理条例»

import Std

/- 《漯河市沙澧河风景名胜区条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市沙澧河风景名胜区条例»

/- 原文
第二条　沙澧河风景名胜区（以下简称风景区）的规划、建设、保护、利用和管理，适用本条例。
本条例未作规定的，适用有关法律、法规的规定。
-/

/- 风景名胜区事项的条例适用与补充规则。风景区内规划、建设、保护、利用和管理事项适用本条例，未规定的事项适用有关法律、法规。 -/
inductive ScenicMatter where
  | planning | construction | protection | utilization | management | other

def inScenicRegulationScope : ScenicMatter → Bool
  | .other => false
  | _ => true

def scenicGapUsesRelevantLaw (inScenicArea : Bool) (matter : ScenicMatter)
    (providedByRegulation : Bool) : Bool :=
  inScenicArea && inScenicRegulationScope matter && !providedByRegulation

theorem unprovidedScenicMatterUsesOtherLaw (matter : ScenicMatter) :
    scenicGapUsesRelevantLaw true matter false = inScenicRegulationScope matter := by
  cases matter <;> rfl

example : scenicGapUsesRelevantLaw true .protection false = true := by decide
example : scenicGapUsesRelevantLaw true .planning true = false := by decide

/- 原文
第十二条　在风景区内从事禁止范围以外的建设活动，应当经风景区管理机构审核后，在工程项目可行性研究阶段，开展生态环境、通航、防汛、桥梁等影响评价，并依照有关法律、法规的规定办理审批手续。
-/

/- 风景区内禁止范围以外的建设活动。先经管理机构审核，再在可行性研究阶段开展相关影响评价，并依法办理审批手续。 -/
def scenicConstructionProcedureMet (reviewStep assessmentStep : Nat)
    (assessmentAtFeasibility relatedAssessmentsConducted statutoryApprovalsHandled : Bool) :
    Prop :=
  reviewStep < assessmentStep ∧ assessmentAtFeasibility = true ∧
    relatedAssessmentsConducted = true ∧ statutoryApprovalsHandled = true

theorem reviewPrecedesImpactAssessment (review assessment : Nat) :
    scenicConstructionProcedureMet review assessment true true true ↔
      review < assessment := by
  simp [scenicConstructionProcedureMet]

example : scenicConstructionProcedureMet 1 2 true true true := by
  unfold scenicConstructionProcedureMet
  decide

example : ¬ scenicConstructionProcedureMet 2 1 true true true := by
  unfold scenicConstructionProcedureMet
  decide

end LocalLaw.«河南省».«漯河市».«漯河市沙澧河风景名胜区条例»

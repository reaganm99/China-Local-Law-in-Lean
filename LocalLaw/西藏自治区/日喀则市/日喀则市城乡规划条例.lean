import Std

/- 《日喀则市城乡规划条例》
日喀则市人民代表大会常务委员会 · 索引公布日 2018-12-25，施行日 2018-12-27
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市城乡规划条例»

/- 原文
第十六条　专项规划由城乡规划主管部门组织编制的，报同级人民政府审批；由相关主管部门组织编制的，应当征求城乡规划主管部门同意后，报同级人民政府审批。
-/

/- 专项规划报送审批程序。城乡规划主管部门组织编制的专项规划报同级人民政府审批，相关主管部门组织编制的增加事先征得城乡规划主管部门同意的要求。 -/
inductive PlanningOrganizer where
  | planningAuthority
  | relatedAuthority

def satisfiesSpecialPlanSubmissionProcedure
    (organizer : PlanningOrganizer)
    (priorPlanningConsent submittedToSameLevelGovernmentForApproval : Bool) : Bool :=
  submittedToSameLevelGovernmentForApproval && (match organizer with
    | .planningAuthority => true
    | .relatedAuthority => priorPlanningConsent)

theorem related_department_submission_requires_prior_planning_consent (submitted : Bool) :
    satisfiesSpecialPlanSubmissionProcedure .relatedAuthority false submitted = false := by
  cases submitted <;> rfl

example : satisfiesSpecialPlanSubmissionProcedure .planningAuthority false true = true := rfl
example : satisfiesSpecialPlanSubmissionProcedure .relatedAuthority false true = false := rfl
example : satisfiesSpecialPlanSubmissionProcedure .relatedAuthority true false = false := rfl

/- 原文
第六十四条　本条例下列用语含义。
（一）城市设计：是指落实城市规划、指导建筑设计、塑造城市特色风貌的有效手段，贯穿于城市规划建设管理全过程。
（二）建筑退界：是指建筑控制线与规划地块边界之间的距离，避免城市建设过于拥挤与混乱，保证必要的安全距离和救灾、疏散通道，保证良好的城市空间和景观环境，预留必要的人行活动空间、交通空间、工程管理布置空间和建设缓冲空间。
-/

/- 城市设计的贯穿范围。城市设计贯穿城市规划、建设和管理全过程。 -/
def coversUrbanDesignProcess (planning construction management : Prop) : Prop :=
  planning ∧ construction ∧ management

theorem urban_design_process_requires_management
    (planning construction management : Prop)
    (missingManagement : ¬ management) :
    ¬ coversUrbanDesignProcess planning construction management :=
  fun coverage => missingManagement coverage.2.2

example : coversUrbanDesignProcess True True True := by
  unfold coversUrbanDesignProcess
  decide

example : ¬ coversUrbanDesignProcess True True False := by
  unfold coversUrbanDesignProcess
  decide

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市城乡规划条例»

import Std

/- 《许昌市城乡规划条例》
许昌市人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2025-12-23
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市城乡规划条例»

/- 原文
第二十六条　取得建设工程规划许可证后十二个月内未开工建设，在有效期届满三十日前又未提出延期申请，或者提出延期申请，核发机关决定不予延期的，建设工程规划许可证期满自行失效。
核发机关在作出延期决定前，自然资源主管部门已经认定为闲置土地进行处理且依法向核发机关通报情况的，核发机关不予延期许可。
-/

/- 建设工程规划许可证期满自行失效。期满且十二个月内未开工，期限内未申请延期或申请被拒的，许可证自行失效。 -/
inductive ExtensionStatus where
  | noRequestByDeadline
  | denied
  | other

def planningPermitExpires (termEnded startedWithinTwelveMonths : Bool)
    (extension : ExtensionStatus) : Bool :=
  termEnded && !startedWithinTwelveMonths &&
    (match extension with
     | .noRequestByDeadline | .denied => true
     | .other => false)

theorem permitExpiresAfterDenial : planningPermitExpires true false .denied = true := by
  decide

example : planningPermitExpires true false .noRequestByDeadline = true := by decide
example : planningPermitExpires true true .denied = false := by decide
example : planningPermitExpires false false .denied = false := by decide

/- 原文
第四十四条　未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处违法建设工程造价百分之五以上百分之十以下罚款；无法采取改正措施消除对规划实施的影响的，限期拆除，不能拆除的，没收该建筑物、构筑物或者违法收入，可以并处违法建设工程造价百分之十以下罚款。
-/

/- 可改正违法建设的工程造价罚款比例。未获许可或未按许可建设，且可改正消除对规划实施的影响的，适用百分之五至百分之十的罚款比例。比例用万分数表示。 -/
def correctableConstructionFine (hasPermit followsPermit canCorrect : Bool)
    (rateBasisPoints : Nat) : Prop :=
  (hasPermit = false ∨ followsPermit = false) ∧ canCorrect = true ∧
    500 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 1000

theorem correctableFineHasUpperBound {rate : Nat} {followsPermit : Bool}
    (valid : correctableConstructionFine false followsPermit true rate) : rate ≤ 1000 :=
  valid.2.2.2

example : correctableConstructionFine false true true 500 := by
  unfold correctableConstructionFine
  decide
example : ¬ correctableConstructionFine true false true 1001 := by
  unfold correctableConstructionFine
  decide
example : ¬ correctableConstructionFine false true false 750 := by
  unfold correctableConstructionFine
  decide

end LocalLaw.«河南省».«许昌市».«许昌市城乡规划条例»


/- 《许昌市城乡规划条例》
许昌市人民代表大会常务委员会 · 索引公布日 2025-12-23，施行日 2025-12-23
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市城乡规划条例».Extra9

/- 原文
第九条　城乡规划中交通、绿化、水利、电力、热力、燃气、通信、教育、文物、消防、给排水、广播电视、医疗卫生、环境卫生、环境保护、地下空间及人民防空、防灾减灾等专项规划，由行业主管部门会同城乡规划等相关主管部门共同组织编制，报本级人民政府审批。
-/

/- 城乡规划专项规划的共同组织编制和报批程序。以交通、绿化等城乡专项规划的共通程序为范围。行业主管部门应会同城乡规划等相关主管部门共同组织编制，并报本级人民政府审批。 -/
def specialPlanProcedure
    (jointlyOrganizedWithRelevantAuthorities submittedToSameLevelGovernment : Bool) : Bool :=
  jointlyOrganizedWithRelevantAuthorities && submittedToSameLevelGovernment

theorem specialPlanProcedureIff (jointlyOrganized submitted : Bool) :
    specialPlanProcedure jointlyOrganized submitted = true ↔
      jointlyOrganized = true ∧ submitted = true := by
  cases jointlyOrganized <;> cases submitted <;> decide

example : specialPlanProcedure true true = true := by decide
example : specialPlanProcedure true false = false := by decide
example : specialPlanProcedure false true = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市城乡规划条例».Extra9

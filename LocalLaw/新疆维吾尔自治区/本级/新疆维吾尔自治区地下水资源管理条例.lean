import Std

/- 《新疆维吾尔自治区地下水资源管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地下水资源管理条例»

/- 原文
第十五条　在同一水文地质单元内的相邻区域开采地下水，开采方所在地水行政主管部门在批准取水许可申请前，应当征求相邻方水行政主管部门的意见；不能达成一致意见的，开采方水行政主管部门不得单方面批准开采地下水。确需开采地下水的，取水许可由其共同的上一级水行政主管部门受理并审批。
-/

/- 同一水文地质单元内的相邻区域。本地批准前征求意见且意见须一致，不一致但确需开采时由共同上一级受理审批。 -/
inductive PermitRoute where
  | consult | localReview | commonSuperior | noLocalApproval
  deriving DecidableEq

def permitRoute (consulted agreed necessary : Bool) : PermitRoute :=
  if !consulted then .consult
  else if agreed then .localReview
  else if necessary then .commonSuperior
  else .noLocalApproval

theorem disagreementRoutesToCommonSuperior :
    permitRoute true false true = .commonSuperior := rfl

example : permitRoute true true false = .localReview := rfl
example : permitRoute true false false = .noLocalApproval := rfl
example : permitRoute false true true = .consult := rfl

/- 原文
第十九条　县级以上人民政府水行政主管部门应当建立地下水取水工程登记管理制度，对地下水取水工程的数量、位置、设备运行和管理使用情况登记造册，实行信息动态管理。
更新井、将勘探井变为取水井使用的，应当向有管辖权的水行政主管部门提出申请，未经批准不得更新和使用。
关停、报废地下水取水工程，产权人应当在停工或者停止取水之日起十五个工作日内到地下水取水工程所在地县（市、区）水行政主管部门办理注销手续，并按照规定封填。
-/

/- 关停或报废地下水取水工程。产权人须在停工或停止取水之日起十五个工作日内向所在地县级水行政主管部门办理注销，并按规定封填。 -/
def closureCompliant (workdays : Nat) (filedLocally sealedAsRequired : Bool) : Prop :=
  workdays ≤ 15 ∧ filedLocally = true ∧ sealedAsRequired = true

theorem timelyClosureWithinFifteen (workdays : Nat) (filed sealed : Bool)
    (h : closureCompliant workdays filed sealed) : workdays ≤ 15 := h.1

example : closureCompliant 15 true true := by unfold closureCompliant; decide
example : ¬ closureCompliant 16 true true := by unfold closureCompliant; decide
example : ¬ closureCompliant 15 false true := by unfold closureCompliant; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区地下水资源管理条例»

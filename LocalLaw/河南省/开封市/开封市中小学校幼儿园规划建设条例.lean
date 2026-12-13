import Std

/-
《开封市中小学校幼儿园规划建设条例》 · 2019-10-28公布，自2020-01-01施行
制定机关　开封市人民代表大会常务委员会
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
-/

namespace LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例»

/- 原文 · 第二十六条（全文）
第二十六条　配建中小学校、幼儿园应当与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用。分期建设的住宅建设项目，配建中小学校、幼儿园应当与首期住宅建设项目同步设计、同步施工、同步验收、同步交付使用。
-/

-- 已确定条例适用且项目须配建。布尔值表示对应审批或建设环节是否同步。
structure Alignment where
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def aligned (phase : Alignment) : Prop :=
  phase.design = true ∧ phase.construction = true ∧
    phase.acceptance = true ∧ phase.delivery = true

-- wholeOrFirst 在分期项目中取首期，在其余项目中取住宅建设项目整体。
def meetsSyncRule (approvalsTogether : Bool) (wholeOrFirst : Alignment) : Prop :=
  approvalsTogether = true ∧ aligned wholeOrFirst

theorem laterPhaseCannotReplaceFirst (approvalsTogether : Bool)
    (first later : Alignment) (h : ¬ aligned first) (_ : aligned later) :
    ¬ meetsSyncRule approvalsTogether first :=
  fun compliant => h compliant.2

example : meetsSyncRule true ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule, aligned]

example : ¬ meetsSyncRule false ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule]

example : ¬ meetsSyncRule true ⟨true, true, true, false⟩ := by
  apply laterPhaseCannotReplaceFirst true _ ⟨true, true, true, true⟩ <;>
    simp [aligned]

end LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例»


/- 《开封市中小学校幼儿园规划建设条例》
开封市人民代表大会常务委员会 · 索引公布日 2019-10-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
-/

namespace LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例».Extra39

/- 原文
第三十九条　祥符区在全面履行区政府职能前按原职能执行本条例。
-/

/- 祥符区全面履行区政府职能前的过渡规则。祥符区在全面履行区政府职能之前，按原职能执行条例。 -/
def originalFunctionsRuleApplies (isXiangfu : Bool) (date fullPerformanceStart : Nat) : Prop :=
  isXiangfu = true ∧ date < fullPerformanceStart

theorem xiangfuUsesOriginalFunctionsBeforeFullPerformance (date fullPerformanceStart : Nat) :
    originalFunctionsRuleApplies true date fullPerformanceStart ↔
      date < fullPerformanceStart := by
  simp [originalFunctionsRuleApplies]

example : originalFunctionsRuleApplies true 9 10 := by
  unfold originalFunctionsRuleApplies
  decide
example : ¬ originalFunctionsRuleApplies true 10 10 := by
  unfold originalFunctionsRuleApplies
  decide
example : ¬ originalFunctionsRuleApplies false 9 10 := by
  unfold originalFunctionsRuleApplies
  decide

end LocalLaw.«河南省».«开封市».«开封市中小学校幼儿园规划建设条例».Extra39

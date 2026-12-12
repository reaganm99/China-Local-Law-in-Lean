import Std

/- 《台州市文明行为促进条例》
台州市人民代表大会 · 索引公布日 2020-08-20，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751add57073005
-/

namespace LocalLaw.«浙江省».«台州市».«台州市文明行为促进条例»

/- 原文
第十六条　行政执法人员在执法过程中应当出示证件，语言文明，方式得当，做到依法、公正、规范、文明。
-/

/- 执法过程中出示证件、用语及方式要求。行政执法人员在执法过程中应出示证件、语言文明且方式得当 -/
def conductMeetsListedRequirements (inEnforcement showsCredentials civilLanguage appropriateMeans : Bool) : Prop :=
  inEnforcement = true →
    showsCredentials = true ∧ civilLanguage = true ∧ appropriateMeans = true

theorem missing_credentials_defeat_compliance (civilLanguage appropriateMeans : Bool) :
    ¬ conductMeetsListedRequirements true false civilLanguage appropriateMeans := by
  simp [conductMeetsListedRequirements]

example : conductMeetsListedRequirements true true true true := by simp [conductMeetsListedRequirements]
example : ¬ conductMeetsListedRequirements true true false true := by simp [conductMeetsListedRequirements]
example : ¬ conductMeetsListedRequirements true false true true := by simp [conductMeetsListedRequirements]

/- 原文
第三十四条　因违反本条例规定，应当受到罚款处罚的，违法行为人可以向行政主管部门申请参加社会服务，经相关部门同意并完成相应社会服务的，可以依法从轻、减轻或者不予罚款处罚。
社会服务的具体办法，由市人民政府制定。
-/

/- 第一款社会服务后可以依法从轻、减轻或不予罚款的条件。对违反本条例应受罚款的行为，经申请、部门同意且完成相应社会服务，进入依法从轻、减轻或不予罚款的裁量范围 -/
def qualifiesForFineDiscretion (violatesAndFinable applied approved completed : Bool) : Prop :=
  violatesAndFinable = true ∧ applied = true ∧ approved = true ∧ completed = true

theorem approval_without_completion_is_insufficient :
    ¬ qualifiesForFineDiscretion true true true false := by
  simp [qualifiesForFineDiscretion]

example : qualifiesForFineDiscretion true true true true := by simp [qualifiesForFineDiscretion]
example : ¬ qualifiesForFineDiscretion true true false true := by simp [qualifiesForFineDiscretion]
example : ¬ qualifiesForFineDiscretion false true true true := by simp [qualifiesForFineDiscretion]

end LocalLaw.«浙江省».«台州市».«台州市文明行为促进条例»

import Std

/- 《通化市城乡规划管理条例》
通化市人民代表大会常务委员会 · 索引公布日 2016-11-17
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
-/

namespace LocalLaw.«吉林省».«通化市».«通化市城乡规划管理条例»

/- 原文
第三十五条　建设单位或者个人应当按照乡村建设规划许可的规定进行建设，不得随意变更。确需变更的，被许可人应当向作出乡村建设规划许可决定的行政机关提出申请，依法办理变更手续。
第5章  监督检查
-/

/- 乡村建设规划许可变更。确需变更的，由被许可人向原许可决定机关申请并依法办理变更手续 -/
def changeProcedureSatisfied
    (changeNecessary filedByPermitHolder filedWithOriginalAuthority
      followedLegalProcedure : Bool) : Bool :=
  changeNecessary && filedByPermitHolder && filedWithOriginalAuthority && followedLegalProcedure

theorem necessary_change_requires_original_authority
    (filedByHolder originalAuthority procedure : Bool) :
    changeProcedureSatisfied true filedByHolder originalAuthority procedure = true ↔
      filedByHolder = true ∧ originalAuthority = true ∧ procedure = true := by
  cases filedByHolder <;> cases originalAuthority <;> cases procedure <;> decide

example : changeProcedureSatisfied true true true true = true := by decide
example : changeProcedureSatisfied true true false true = false := by decide

/- 原文
第四十六条　建设单位或者个人有下列行为之一的，由所在地人民政府城乡规划主管部门责令限期拆除，可以并处临时建设工程造价一倍以下的罚款:
(一)未经批准进行临时建设的；
(二)未按照批准内容进行临时建设的；
(三)临时建筑物、构筑物超过批准期限不拆除的。
-/

/- 违法临时建设的限期拆除。未经批准、偏离批准内容或超过批准期限仍不拆除，任一情形触发限期拆除 -/
def requiresTemporaryConstructionRemoval
    (builtWithoutApproval builtContraryToApproval retainedBeyondApprovedPeriod : Bool) : Bool :=
  builtWithoutApproval || builtContraryToApproval || retainedBeyondApprovedPeriod

theorem any_temporary_construction_violation_requires_removal
    (noApproval contrary retained : Bool) :
    requiresTemporaryConstructionRemoval noApproval contrary retained = true ↔
      noApproval = true ∨ contrary = true ∨ retained = true := by
  cases noApproval <;> cases contrary <;> cases retained <;> decide

example : requiresTemporaryConstructionRemoval false false true = true := by decide
example : requiresTemporaryConstructionRemoval false false false = false := by decide

/- 原文
第五十二条　在重点片区、特定地块擅自改变建筑立面结构、造型、色调的，由所在地人民政府责成有关部门责令限期改正，拒不执行的，处二千元以上二万元以下的罚款。
第7章 　附 则
-/

/- 擅改建筑立面后拒不改正的罚款。在重点片区或特定地块擅改建筑立面，经责令限期改正后仍拒不执行，罚款二千至二万元 -/
def facadeFineWithinArticle
    (inDesignatedArea unauthorizedFacadeChange refusedCorrectionOrder : Bool)
    (fine : Nat) : Bool :=
  inDesignatedArea && unauthorizedFacadeChange && refusedCorrectionOrder &&
    decide (2000 ≤ fine ∧ fine ≤ 20000)

theorem facade_fine_inclusive_bounds (fine : Nat) :
    facadeFineWithinArticle true true true fine = true ↔
      2000 ≤ fine ∧ fine ≤ 20000 := by
  simp [facadeFineWithinArticle]

example : facadeFineWithinArticle true true true 2000 = true := by decide
example : facadeFineWithinArticle true true true 20000 = true := by decide
example : facadeFineWithinArticle true true true 20001 = false := by decide
example : facadeFineWithinArticle true true false 2000 = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市城乡规划管理条例»

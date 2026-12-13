import Std

/- 《河池市红色文化遗址保护条例》
河池市人民代表大会常务委员会 · 索引公布日 2022-12-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市红色文化遗址保护条例»

/- 原文
第十二条　红色文化遗址实行原址保护原则。
项目建设单位在前期规划时应当避开红色文化遗址进行规划建设，确因公共利益需要进行项目建设，对红色文化遗址无法实施原址保护的，可以实施迁移异地保护，建设单位应当征求当地文化和旅游、退役军人事务、自然资源、住房城乡建设等部门意见，按遗址级别报同级人民政府批准。
-/

/- 迁移异地保护的条件及程序。确因公共利益需要建设且无法原址保护时，建设单位征求相关部门意见，并按遗址级别报同级政府批准。 -/
def relocationRequirementsMet
    (publicInterest impossibleInPlace departmentsConsulted sameLevelApproval : Bool) : Bool :=
  publicInterest && impossibleInPlace && departmentsConsulted && sameLevelApproval

theorem relocation_requires_same_level_approval (interest impossible consulted : Bool) :
    relocationRequirementsMet interest impossible consulted false = false := by
  simp [relocationRequirementsMet]

example : relocationRequirementsMet true true true true = true := by decide
example : relocationRequirementsMet true false true true = false := by decide
example : relocationRequirementsMet true true false true = false := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市红色文化遗址保护条例»

import Std

/- 《阜新市优化营商环境条例》
阜新市人民代表大会常务委员会 · 索引公布日 2025-04-10，施行日 2025-04-10
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市优化营商环境条例»

/- 原文
第七条　国家规定的市场准入负面清单以外的领域，各类市场主体均可以依法平等进入，市、县人民政府及其有关部门不得设置限制性条款。
市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护、生态环境保护等方面法定义务，承担社会责任，接受社会监督。
-/

/- 第一款市场准入。负面清单外市场主体可以依法平等进入，市、县政府及其有关部门不得在该领域设置限制性条款。 -/
def EqualEntry (outsideList lawful : Bool) : Bool := outsideList && lawful

def RestrictiveClauseBarred (outsideList coveredAuthority : Bool) : Bool :=
  outsideList && coveredAuthority

theorem restrictionBarIndependentOfEntryCompliance :
    EqualEntry true false = false ∧ RestrictiveClauseBarred true true = true := by decide

example : EqualEntry true true = true := by decide
example : RestrictiveClauseBarred true false = false := by decide

/- 原文
第十九条　各级人民政府和有关部门、单位、开发区管理机构签订招商引资、特许经营、政府采购等合同或者协议，应当经本级人民政府或者本单位承担法制审核职责的机构进行合法性审查后，方可签订。
-/

/- 政府等机构签订协议前的合法性审查。属于本条范围的机构和协议，须由本级政府或本单位承担法制审核职责的机构在签订前作合法性审查。 -/
def ReviewSatisfied (covered priorGovernmentReview priorUnitReview : Bool) : Bool :=
  !covered || priorGovernmentReview || priorUnitReview

theorem eitherDesignatedReviewerSuffices :
    ReviewSatisfied true true false = true ∧ ReviewSatisfied true false true = true := by decide

example : ReviewSatisfied true true true = true := by decide
example : ReviewSatisfied true false false = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市优化营商环境条例»

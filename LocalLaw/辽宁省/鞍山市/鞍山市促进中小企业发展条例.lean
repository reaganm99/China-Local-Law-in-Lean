import Std

/- 《鞍山市促进中小企业发展条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市促进中小企业发展条例»

/- 原文
第十四条　法律、行政法规没有明令禁止进入的行业和领域以及国家承诺对外开放的行业和领域，中小企业均可以平等进入。
-/

/- 中小企业平等进入。中小企业在未被法律和行政法规明令禁止进入，或者国家承诺对外开放的行业和领域享有平等进入资格 -/
def mayEnterEqually (isSme prohibitedByLaw prohibitedByAdministrativeRegulation
    openingCommitment : Bool) : Bool :=
  isSme && (!(prohibitedByLaw || prohibitedByAdministrativeRegulation) ||
    openingCommitment)

theorem openingCommitmentAllowsEqualEntry (byLaw byRegulation : Bool) :
    mayEnterEqually true byLaw byRegulation true = true := by
  cases byLaw <;> cases byRegulation <;> rfl

example : mayEnterEqually true false false false = true := rfl
example : mayEnterEqually true false true false = false := rfl
example : mayEnterEqually false false false true = false := rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市促进中小企业发展条例»

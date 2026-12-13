import Std

/- 《辽宁省企业工资集体协商条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612806044747b2
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省企业工资集体协商条例»

/- 原文
第三十六条　行业工资专项集体合同由企业代表组织按照本条例第二十九条之规定，报送人力资源和社会保障主管部门。没有建立企业代表组织的，由首席协商代表企业或者行业工会负责报送。
-/

/- 行业工资专项集体合同报送。有人力资源和社会保障主管部门作为报送对象，企业代表组织未建立时改由两类备用主体之一报送 -/
inductive IndustryFiler
  | employerOrganization | leadNegotiatorEnterprise | industryUnion
  deriving DecidableEq

def industryFilingRoute (hasOrganization : Bool) (filer : IndustryFiler)
    (toLaborDepartment : Bool) : Prop :=
  toLaborDepartment = true ∧
    (if hasOrganization then filer = .employerOrganization
     else filer = .leadNegotiatorEnterprise ∨ filer = .industryUnion)

theorem article36_fallbackFiler (filer : IndustryFiler) (toLaborDepartment : Bool) :
    industryFilingRoute false filer toLaborDepartment ↔
      toLaborDepartment = true ∧
        (filer = .leadNegotiatorEnterprise ∨ filer = .industryUnion) := by
  rfl

example : industryFilingRoute false .industryUnion true := by
  unfold industryFilingRoute
  decide
example : ¬ industryFilingRoute true .industryUnion true := by
  unfold industryFilingRoute
  decide

/- 原文
第四十八条　企业违反本条例规定，有下列情形之一的，由人力资源和社会保障主管部门以书面形式责令限期改正；逾期拒不改正的，依照下列规定处罚：
（一）拒绝或者无正当理由拖延工资集体协商的，对一百人以下的企业处五千元罚款，超过一百人不足二千人的企业处二万元罚款，二千人以上的企业处四万元罚款；
（二）提供虚假工资集体协商有关情况和资料的，对企业处一万元罚款；
（三）拒不履行生效的工资专项集体合同的，对一百人以下的企业处五千元罚款，超过一百人不足二千人的企业处二万元罚款，二千人以上的企业处四万元罚款；
（四）违反本条例第十八条第二款规定的，责令企业补发工资集体协商代表应得的工资等待遇。
-/

/- 第四十八条第一项罚款。对拒绝或者无正当理由拖延协商的企业，按书面限期改正及逾期拒不改正的事实判断是否进入罚款阶段，再以人数分档 -/
def bargainingFine (refusalOrUnjustifiedDelay writtenOrder overdueRefusal : Bool)
    (workers : Nat) : Option Nat :=
  if refusalOrUnjustifiedDelay && writtenOrder && overdueRefusal then
    if workers ≤ 100 then some 5000
    else if workers < 2000 then some 20000
    else some 40000
  else none

theorem article48_requiresUncorrectedOrder (workers : Nat) (b : Bool) :
    bargainingFine b true false workers = none := by
  cases b <;> rfl

example : bargainingFine true true true 100 = some 5000 := by decide
example : bargainingFine true true true 101 = some 20000 := by decide
example : bargainingFine true true true 2000 = some 40000 := by decide
example : bargainingFine true false true 2000 = none := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省企业工资集体协商条例»

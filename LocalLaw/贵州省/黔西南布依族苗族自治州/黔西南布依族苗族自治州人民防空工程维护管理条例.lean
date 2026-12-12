import Std

/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例»

/- 原文
第七条　人民防空工程的所有权归属，依照《中华人民共和国民法典》等法律的规定确定。人民防空工程可以依法办理不动产登记，不动产登记机构应当在不动产登记簿和附栏注明人民防空工程。
-/

/- 不动产登记。适用登记注明义务时，登记簿和附栏均须注明。 -/
def designationRecorded (register annex : Bool) : Bool :=
  register && annex

theorem annotation_requires_annex (register : Bool) :
    designationRecorded register false = false := by
  cases register <;> rfl

example : designationRecorded true true = true := rfl
example : designationRecorded false true = false := rfl

/- 原文
第十五条　违反本条例第十一条第一项至第四项规定的，由县级以上人民政府人民防空主管部门给予警告，责令限期改正，对个人并可处以1000元以上5000元以下罚款，对单位并可处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿。
-/

/- 行政罚款数额。如决定并处罚款，个人和单位分别适用各自的含端点金额区间。 -/
def fineWithinRange (isEntity : Bool) (yuan : Nat) : Bool :=
  if isEntity then decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  else decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem individual_ceiling_excludes_entity :
    fineWithinRange false 5000 = true ∧ fineWithinRange true 5000 = false := by
  decide

example : fineWithinRange true 50000 = true := rfl
example : fineWithinRange false 999 = false := rfl

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例»

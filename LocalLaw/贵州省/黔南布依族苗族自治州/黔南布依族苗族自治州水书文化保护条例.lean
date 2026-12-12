import Std

/- 《黔南布依族苗族自治州水书文化保护条例》
黔南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2018-11-09，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016730848443161b
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州水书文化保护条例»

/- 原文
第十一条　自治州和相关的县级人民政府档案管理部门对于集体、个人所有的水书文献典籍原件损毁严重或者濒临灭失的，有权采取代为保管等确保其完整和安全的措施；必要时，可以收购或者征购。
-/

/- 集体或个人所有的水书文献典籍原件。损毁严重或濒临灭失时，档案管理部门可采取保护措施，必要时可收购或征购。 -/
def mayProtect (collectiveOrPrivate severelyDamaged atRisk : Bool) : Bool :=
  collectiveOrPrivate && (severelyDamaged || atRisk)

def mayAcquire (collectiveOrPrivate severelyDamaged atRisk necessary : Bool) : Bool :=
  mayProtect collectiveOrPrivate severelyDamaged atRisk && necessary

theorem acquisition_requires_necessity (owner damaged risk : Bool) :
    mayAcquire owner damaged risk false = false := by
  simp [mayAcquire]

example : mayAcquire true false true true = true := by decide
example : mayAcquire true false false true = false := by decide

/- 原文
第二十八条　违反本条例第二十五条第二款规定，尚不构成犯罪的，由自治州、相关县文化主管部门责令改正；有违法所得的，没收违法所得，处以5000元以上2万元以下罚款。
-/

/- 违反第二十五条第二款且尚不构成犯罪的处理。责令改正，有违法所得的还没收违法所得并处五千元至二万元罚款。 -/
def correctionRequired (unauthorizedExport constitutesCrime : Bool) : Prop :=
  unauthorizedExport = true ∧ constitutesCrime = false

def confiscationAndFine (unauthorizedExport constitutesCrime illicitGain : Bool)
    (fineYuan : Nat) : Prop :=
  correctionRequired unauthorizedExport constitutesCrime ∧ illicitGain = true ∧
    5000 ≤ fineYuan ∧ fineYuan ≤ 20000

theorem fine_endpoints_allowed :
    confiscationAndFine true false true 5000 ∧
    confiscationAndFine true false true 20000 := by
  unfold confiscationAndFine correctionRequired
  decide

example : confiscationAndFine true false true 10000 := by
  unfold confiscationAndFine correctionRequired
  decide
example : ¬ confiscationAndFine true false false 10000 := by
  unfold confiscationAndFine correctionRequired
  decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«黔南布依族苗族自治州水书文化保护条例»

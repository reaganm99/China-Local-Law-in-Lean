import Std

/- 《黑龙江省职业教育条例》
黑龙江省人民代表大会常务委员会 · 索引公布日 2018-06-28，施行日 2018-06-28
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省职业教育条例»

/- 原文
第十七条　行业组织和企业、事业单位可以根据自身的特点和条件，通过举办、联合举办或者委托职业学校、职业培训机构实施职业教育。\
联合办学或者委托办学的，应当签订合同，明确经费、师资、设施、专业设置、教学管理和毕业生录（聘）用等内容。\
-/

/- 第二款，联合办学或委托办学的合同要求。联合办学或委托办学应签订合同，并明确经费、师资、设施、专业设置、教学管理和毕业生录（聘）用。 -/
def article17ContractCompliant
    (joint entrusted signed funding teachers facilities programs management hiring : Bool) : Bool :=
  !(joint || entrusted) ||
    (signed && funding && teachers && facilities && programs && management && hiring)

theorem jointContractNeedsGraduateHiring
    (entrusted signed funding teachers facilities programs management : Bool) :
    article17ContractCompliant true entrusted signed funding teachers facilities programs management false =
      false := by
  simp [article17ContractCompliant]

example : article17ContractCompliant false true true true true true true true true = true := by decide
example : article17ContractCompliant false true false true true true true true true = false := by decide

/- 原文
第三十四条　职业学校和职业培训机构举办者应当按照学生人数平均经费标准足额拨付职业教育经费，具体标准由省教育行政部门会同省财政部门制定。\
-/

/- 举办者按学生人数和适用生均标准足额拨付。以同一经费单位表示生均标准和实拨金额，足额拨付要求实拨金额至少达到学生人数乘以标准。 -/
def article34AllocationSufficient (students perStudent allocated : Nat) : Prop :=
  students * perStudent ≤ allocated

theorem exactPerStudentAllocationIsSufficient (students perStudent : Nat) :
    article34AllocationSufficient students perStudent (students * perStudent) :=
  Nat.le_refl _

example : article34AllocationSufficient 120 500 60000 := by
  unfold article34AllocationSufficient
  decide
example : ¬ article34AllocationSufficient 120 500 59999 := by
  unfold article34AllocationSufficient
  decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省职业教育条例»

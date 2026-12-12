import Std

/- 《凉山彝族自治州中医药保护条例》
凉山彝族自治州人民代表大会常务委员会 · 索引公布日 2022-12-07，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州中医药保护条例»

/- 原文
第四条　自治州、县（市）人民政府应当为中医药保护发展提供政策支持和条件保障，将中医药保护发展纳入国民经济和社会发展规划，完善中医药保护发展领导机制，协调解决中医药保护发展中的问题。设立中医药发展专项资金，用于中医药事业传承、创新、发展。
-/

/- 专项资金用途。以枚举表示支出用途，传承、创新、发展皆属专项资金所列用途。 -/
inductive FundPurpose where
  | preservation | innovation | development | unrelated
  deriving DecidableEq

def coveredFundPurpose : FundPurpose → Bool
  | .preservation | .innovation | .development => true
  | .unrelated => false

theorem preservationIsCovered : coveredFundPurpose .preservation = true := rfl

example : coveredFundPurpose .innovation = true := rfl
example : coveredFundPurpose .unrelated = false := rfl

/- 原文
第十九条　合并、撤销政府举办的中医医疗机构或者改变其性质的，应当征求上一级人民政府中医药主管部门意见，并向省人民政府中医药主管部门报告。
-/

/- 政府举办机构调整手续。政府举办的中医医疗机构发生合并、撤销或性质改变时，核对是否已征求上一级主管部门意见并向省级主管部门报告。 -/
inductive InstitutionChange where
  | merge | close | changeNature | other

def changeProceduresMet (governmentRun : Bool) (change : InstitutionChange)
    (consultedNextLevel reportedToProvince : Bool) : Bool :=
  match change with
  | .merge | .close | .changeNature =>
    !governmentRun || (consultedNextLevel && reportedToProvince)
  | .other => true

theorem reportAloneInsufficientForClosure :
    changeProceduresMet true .close false true = false := rfl

example : changeProceduresMet true .merge true true = true := rfl
example : changeProceduresMet true .changeNature true false = false := rfl

end LocalLaw.«四川省».«凉山彝族自治州».«凉山彝族自治州中医药保护条例»

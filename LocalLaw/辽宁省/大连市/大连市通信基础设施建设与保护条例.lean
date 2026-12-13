import Std

/- 《大连市通信基础设施建设与保护条例》
大连市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市通信基础设施建设与保护条例»

/- 原文
第二十七条　市电信管理机构以及人民政府相关部门工作人员在通信基础设施建设与保护工作中，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。
-/

/- 通信基础设施行政管理人员的处分条件。适用人员在相关工作中出现所列任一违法情形且尚不构成犯罪时依法处分 -/
def disciplinaryGround (coveredWorker relatedWork neglect abuse favoritism crime : Bool) : Bool :=
  coveredWorker && relatedWork && (neglect || abuse || favoritism) && !crime

theorem crimeExcludesThisDisciplinaryGround (coveredWorker relatedWork neglect abuse favoritism : Bool) :
    disciplinaryGround coveredWorker relatedWork neglect abuse favoritism true = false := by
  simp [disciplinaryGround]

example : disciplinaryGround true true false true false false = true := by decide
example : disciplinaryGround true false false true false false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市通信基础设施建设与保护条例»

import Std

/- 《天津市民办教育促进条例》
天津市人民代表大会常务委员会 · 索引公布日 2011-01-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
-/

namespace LocalLaw.«天津市».«本级».«天津市民办教育促进条例»

/- 原文
第三条　民办教育事业属于公益性事业，是国家教育事业的组成部分。民办学校与公办学校具有同等的法律地位。
-/

/- 民办教育公益属性及学校法律地位。民办教育属于公益性事业和国家教育事业组成部分，民办学校与公办学校法律地位同等 -/
inductive SchoolSector where
  | privateSchool | publicSchool

inductive LegalStatus where
  | school

def schoolLegalStatus : SchoolSector → LegalStatus
  | .privateSchool | .publicSchool => .school

def satisfiesPrivateEducationClassification
    (publicWelfare partOfNationalEducation : Bool) : Bool :=
  publicWelfare && partOfNationalEducation

theorem privatePublicLegalStatusEqual :
    schoolLegalStatus .privateSchool = schoolLegalStatus .publicSchool := rfl

example : satisfiesPrivateEducationClassification true true = true := by decide
example : satisfiesPrivateEducationClassification true false = false := by decide

/- 原文
第二十三条　民办学校和公办学校之间、民办学校之间的教师流动，其工龄和教龄均应连续计算。
-/

/- 教师流动的工龄与教龄。民办学校与公办学校之间以及民办学校之间流动时，两类年限连续计算 -/
def transferContinuity (fromSector toSector : SchoolSector) : Option (Bool × Bool) :=
  match fromSector, toSector with
  | .publicSchool, .publicSchool => none
  | _, _ => some (true, true)

theorem privateTransferPreservesBothServiceClocks :
    transferContinuity .privateSchool .privateSchool = some (true, true) := rfl

example : transferContinuity .publicSchool .privateSchool = some (true, true) := by decide
example : transferContinuity .publicSchool .publicSchool = none := by decide

/- 原文
第四十四条　民办学校受教育者在升学、就业、参加先进评选、乘坐交通工具、社会优待、医疗保险等方面，享有与同级同类公办学校受教育者同等的权利。
-/

/- 同级同类教育者权利比较。列举的升学、就业、参加先进评选、交通工具、社会优待、医疗保险等方面适用同级同类公办学校的权利基准 -/
inductive ListedRight where
  | furtherStudy | employment | honors | transport | socialPreferences | healthInsurance

def publicBenchmarkFor (sameLevel sameType : Bool) (_ : ListedRight) : Bool :=
  sameLevel && sameType

theorem comparableStudentsUsePublicBenchmark (area : ListedRight) :
    publicBenchmarkFor true true area = true := rfl

example : publicBenchmarkFor true true .employment = true := by decide
example : publicBenchmarkFor true false .healthInsurance = false := by decide

end LocalLaw.«天津市».«本级».«天津市民办教育促进条例»

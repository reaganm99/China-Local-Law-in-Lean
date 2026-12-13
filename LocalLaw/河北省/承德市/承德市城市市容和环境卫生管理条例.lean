import Std

/- 《承德市城市市容和环境卫生管理条例》
承德市人民代表大会常务委员会 · 索引公布日 2019-03-27，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
-/

namespace LocalLaw.«河北省».«承德市».«承德市城市市容和环境卫生管理条例»

/- 原文
第三十五条　违反本条例第二十条第一款规定，未按规定投放生活垃圾的，予以警告并处二百元的罚款；作业服务单位未按规定作业的，责令改正，并处一千元以上三千元以下的罚款；违反第三款规定，责令改正，对个人处二百元的罚款，对单位处一千元以上三千元以下的罚款。
-/

/- 第二十条第一款的作业服务单位责任。未按规定作业时责令改正，并处闭区间内的罚款。 -/
def serviceSanction (noncompliance correctionOrdered : Bool) (fine : Nat) : Bool :=
  noncompliance && correctionOrdered && decide (1000 ≤ fine ∧ fine ≤ 3000)

theorem serviceFineEndpoints :
    serviceSanction true true 1000 = true ∧ serviceSanction true true 3000 = true := by
  decide

example : serviceSanction true true 2000 = true := by decide
example : serviceSanction true true 3001 = false := by decide
example : serviceSanction true false 2000 = false := by decide

/- 原文
第三十六条　违反本条例第二十一条第一款规定，责令改正，给予警告，对单位处一万元以上三万元以下的罚款；违反第二款规定，处三百元以上五百元以下的罚款；违反第三款规定，责令限期清除，逾期未清除的，处三千元以上五千元以下的罚款；
-/

/- 违反第二十一条第三款的罚款。责令限期清除后逾期未清除的罚款为三千元至五千元。 -/
def roadWasteFine (cleanupOrdered overdueUncleared : Bool) (fine : Nat) : Bool :=
  cleanupOrdered && overdueUncleared && decide (3000 ≤ fine ∧ fine ≤ 5000)

theorem noFineWithoutOverdueCleanup (ordered : Bool) (fine : Nat) :
    roadWasteFine ordered false fine = false := by
  cases ordered <;> simp [roadWasteFine]

example : roadWasteFine true true 5000 = true := by decide
example : roadWasteFine true true 5001 = false := by decide

end LocalLaw.«河北省».«承德市».«承德市城市市容和环境卫生管理条例»

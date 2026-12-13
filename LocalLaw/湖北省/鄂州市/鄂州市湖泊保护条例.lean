import Std

/- 《鄂州市湖泊保护条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例»

/- 原文
第十五条　湖泊保护区和湖泊控制区内已有的不符合湖泊保护规划的建筑物、构筑物和设施，不得改建和扩建，市、区人民政府应当建立逐步退出机制；影响湖泊保护的，由市、区人民政府责成有关部门依照有关法律法规予以处理；属违法建设的，依法予以拆除。
-/

/- 湖泊保护区与控制区既有设施。两类区域内已有的不符合湖泊保护规划的建筑物、构筑物和设施均不得改建、扩建。 -/
def lakeAlterationBarred
    (inProtection inControl existingCoveredWork conformsToPlan : Bool) : Bool :=
  (inProtection || inControl) && existingCoveredWork && !conformsToPlan

theorem protectionZone_noExpansion (inControl : Bool) :
    lakeAlterationBarred true inControl true false = true := by
  simp [lakeAlterationBarred]

example : lakeAlterationBarred false true true false = true := by decide
example : lakeAlterationBarred true false true true = false := by decide
example : lakeAlterationBarred false false true false = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市湖泊保护条例»

import Std

/- 《长沙市株树桥水库饮用水水源保护条例》
长沙市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282673c368fe
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市株树桥水库饮用水水源保护条例»

/- 原文
第七条　本行政区域内株树桥水库集水区域为饮用水水源保护范围，其中包括自然保护区和一级保护区；在一级保护区内划定核心保护区。
-/

/- 株树桥水库饮用水水源保护范围。以行政区域内的水库集水区域确定保护范围，并检查自然保护区和一级保护区对该范围的归属以及核心保护区的嵌套。 -/
def protectedCatchment (inAdministrativeArea inReservoirCatchment : Bool) : Bool :=
  inAdministrativeArea && inReservoirCatchment

def zoningConsistent (inArea inCatchment naturalReserve primaryZone coreZone : Bool) : Bool :=
  (!(naturalReserve || primaryZone) || protectedCatchment inArea inCatchment) &&
  (!coreZone || primaryZone)

theorem coreWithinProtectedCatchment (inArea inCatchment naturalReserve primaryZone : Bool)
    (valid : zoningConsistent inArea inCatchment naturalReserve primaryZone true = true) :
    protectedCatchment inArea inCatchment = true := by
  cases inArea <;> cases inCatchment <;> cases naturalReserve <;> cases primaryZone <;>
    simp_all [zoningConsistent, protectedCatchment]

example : zoningConsistent true true false true true = true := by decide
example : zoningConsistent true true true false true = false := by decide
example : zoningConsistent false true false true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市株树桥水库饮用水水源保护条例»

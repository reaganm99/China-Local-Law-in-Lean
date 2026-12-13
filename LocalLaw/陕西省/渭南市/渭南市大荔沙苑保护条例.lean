import Std

/- 《渭南市大荔沙苑保护条例》
渭南市人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市大荔沙苑保护条例»

/- 原文
第一条　为了保护大荔沙苑（以下简称沙苑）生态环境安全，根据《中华人民共和国土地管理法》、《中华人民共和国防沙治沙法》、《陕西省实施〈中华人民共和国防沙治沙法〉办法》等有关法律法规，结合实际，制定本条例。
-/

/- 立法目的。本条列明保护大荔沙苑生态环境安全的立法目的。 -/
inductive ProposedPurpose where
  | sandLandEcologicalSafety
  | housingAllocation

def servesStatedPurpose : ProposedPurpose → Bool
  | .sandLandEcologicalSafety => true
  | .housingAllocation => false

theorem sandLandPurpose : servesStatedPurpose .sandLandEcologicalSafety = true := rfl

example : servesStatedPurpose .sandLandEcologicalSafety = true := rfl
example : servesStatedPurpose .housingAllocation = false := rfl

/- 原文
第二十条　违反本条例第九条第二项规定，砍挖灌木、药材及其他固沙植物的，由大荔县林业行政主管部门责令其停止违法行为，限期恢复植被，有违法所得的，没收其违法所得。
-/

/- 违法所得没收。违反第九条第二项砍挖固沙植物且有违法所得的，由县林业行政主管部门没收违法所得。 -/
def forestryConfiscatesProceeds (coveredViolation hasProceeds : Bool) : Bool := coveredViolation && hasProceeds

theorem forestryConfiscatesProceedsRule (hasProceeds : Bool) : forestryConfiscatesProceeds true hasProceeds = hasProceeds := rfl

example : forestryConfiscatesProceeds true true = true := rfl
example : forestryConfiscatesProceeds true false = false := rfl

end LocalLaw.«陕西省».«渭南市».«渭南市大荔沙苑保护条例»

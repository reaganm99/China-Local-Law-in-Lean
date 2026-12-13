import Std

/- 《宁德市三都澳海域环境保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市三都澳海域环境保护条例»

/- 原文
第十二条　三都澳海域养殖单位和个人对海水养殖、捕捞过程中产生的病死鱼、饲料袋等垃圾应当集中收集，运至陆地场所作无害化处理、循环再利用或者其他环保措施处置，禁止将生产、生活垃圾直排入海。
-/

/- 三都澳海域生产生活垃圾的排放。生产、生活垃圾禁止直排入海 -/
def marineWasteDischargeProhibited
    (inSanduBay directToSea productionWaste householdWaste : Bool) : Bool :=
  inSanduBay && directToSea && (productionWaste || householdWaste)

theorem direct_discharge_of_either_waste_category_is_prohibited
    (productionWaste householdWaste : Bool)
    (hCategory : productionWaste = true ∨ householdWaste = true) :
    marineWasteDischargeProhibited true true productionWaste householdWaste = true := by
  rcases hCategory with hProduction | hHousehold
  · simp [marineWasteDischargeProhibited, hProduction]
  · simp [marineWasteDischargeProhibited, hHousehold]

example : marineWasteDischargeProhibited true true false true = true := by decide
example : marineWasteDischargeProhibited true false true false = false := by decide

end LocalLaw.«福建省».«宁德市».«宁德市三都澳海域环境保护条例»

import Std

/- 《上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定》
上海市人民代表大会常务委员会 · 索引公布日 2023-12-28，施行日 2023-12-28
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d784e528412d5
-/

namespace LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定»

/- 原文
第一条　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他有关法律法规，结合本市实际情况，制定本规定。
-/

/- 制定依据。规定以地方组织法等有关法律法规为依据，并结合本市实际情况 -/
def districtCongressBasis (usesLegalBasis accountsForShanghai : Bool) : Bool := usesLegalBasis && accountsForShanghai

theorem districtCongressBasisRule (usesLegalBasis : Bool) : districtCongressBasis usesLegalBasis false = false := by simp [districtCongressBasis]

example : districtCongressBasis true true = true := by decide
example : districtCongressBasis true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市人民代表大会常务委员会关于区和乡镇人民代表大会工作的若干规定»

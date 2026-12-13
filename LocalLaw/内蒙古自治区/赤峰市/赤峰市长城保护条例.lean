import Std

/- 《赤峰市长城保护条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市长城保护条例»

/- 原文
第三十一条　市、长城所在地旗县区人民政府应当在保护长城的前提下，选择适宜的长城点段开展国防教育、爱国主义教育和铸牢中华民族共同体意识教育。
按照长城保护规划要求，依法将符合条件的长城点段辟为参观游览区，推动长城保护与旅游业融合发展。
-/

/- 辟为参观游览区的条件。依照保护规划要求，依法选用符合条件的长城点段 -/
def tourismDesignationConditions (planConforming eligible lawful : Bool) : Bool :=
  planConforming && eligible && lawful

theorem tourismDesignationRequiresPlan (eligible lawful : Bool) :
    tourismDesignationConditions false eligible lawful = false := by
  simp [tourismDesignationConditions]

example : tourismDesignationConditions true true true = true := by decide
example : tourismDesignationConditions true false true = false := by decide

/- 原文
第三十二条　违反本条例规定的行为，《中华人民共和国文物保护法》、国务院《长城保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 违反本条例时具体处罚规定的衔接。违反本条例且有关法律法规已对该行为作出具体处罚规定时，从其规定 -/
def referToExternalPenalty (localViolation : Bool) (specificProvisions : List Bool) : Bool :=
  localViolation && specificProvisions.any id

theorem specificProvisionTriggersReferral (otherProvisions : List Bool) :
    referToExternalPenalty true (true :: otherProvisions) = true := by
  simp [referToExternalPenalty, List.any]

example : referToExternalPenalty true [false, true] = true := by decide
example : referToExternalPenalty true [false, false] = false := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市长城保护条例»

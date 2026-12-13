import Std

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2023-06-14，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市渔港和海洋渔业船舶管理条例»

/- 原文
第六条　市、县（市）区人民政府应当建立"三无"船舶的联合认定机制，成立联合认定小组。需要联合认定涉渔"三无"船舶的，联合认定小组应当对船舶进行资料审核、实物勘验和数据比对，经过集体讨论后形成勘验报告，出具联合认定意见。
-/

/- 联合认定程序。需联合认定的涉渔三无船舶，经资料审核、实物勘验和数据比对后，由联合认定小组集体讨论、形成勘验报告并出具意见 -/
def jointDeterminationProcedure
    (documentReview physicalInspection comparison deliberation report opinion : Bool) : Bool :=
  documentReview && physicalInspection && comparison && deliberation && report && opinion

theorem jointDeterminationNeedsDeliberation (report opinion : Bool) :
    jointDeterminationProcedure true true true false report opinion = false := by
  cases report <;> cases opinion <;> decide

example : jointDeterminationProcedure true true true true true true = true := by decide
example : jointDeterminationProcedure true true false true true true = false := by decide

/- 原文
第三十二条　涉渔"三无"船舶在海上航行、停泊的，由有关主管部门没收船舶，并可以对船舶所有者处船价二倍以下罚款。
本条第一款规定以外的"三无"船舶在海上航行、停泊的，由有关主管部门依照法律、法规和国家规定处理。
-/

/- 第一款。涉渔三无船舶在海上航行或停泊的，由有关主管部门没收船舶，并可对所有者处船价二倍以下罚款 -/
def vesselConfiscation (fisheryThreeNo sailingAtSea mooredAtSea : Bool) : Bool :=
  fisheryThreeNo && (sailingAtSea || mooredAtSea)

def ownerFineWithinLimit (fisheryThreeNo sailingAtSea mooredAtSea : Bool)
    (vesselValue proposedFine : Nat) : Bool :=
  vesselConfiscation fisheryThreeNo sailingAtSea mooredAtSea &&
    decide (proposedFine ≤ 2 * vesselValue)

theorem twiceVesselValueWithinLimit (value : Nat) :
    ownerFineWithinLimit true false true value (2 * value) = true := by
  simp [ownerFineWithinLimit, vesselConfiscation]

example : ownerFineWithinLimit true true false 100 200 = true := by decide
example : ownerFineWithinLimit true true false 100 201 = false := by decide
example : ownerFineWithinLimit false true false 100 200 = false := by decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市渔港和海洋渔业船舶管理条例»

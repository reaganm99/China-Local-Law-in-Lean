import Std

/- 《南昌市房屋使用安全管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市房屋使用安全管理条例»

/- 原文
第十七条　使用建筑幕墙的房屋，房屋使用安全责任人应当加强对建筑幕墙的安全检查和维修、养护，发现建筑幕墙存在破损、脱落等安全隐患的，应当及时设置明显的警示标志，并采取相应防护措施。
-/

/- 建筑幕墙责任。使用幕墙时须加强检查、维修养护；发现隐患应及时设置明显警示标志并防护。 -/
def curtainWallCompliance (usesCurtainWall hazardFound inspection maintenance
    timelyConspicuousWarning protectiveMeasures : Bool) : Bool :=
  !usesCurtainWall || (inspection && maintenance &&
    (!hazardFound || (timelyConspicuousWarning && protectiveMeasures)))
theorem curtainWallHazardCompliance (inspection maintenance timelyConspicuousWarning protectiveMeasures : Bool) :
    curtainWallCompliance true true inspection maintenance timelyConspicuousWarning protectiveMeasures = true ↔
    inspection = true ∧ maintenance = true ∧ timelyConspicuousWarning = true ∧ protectiveMeasures = true := by
  simp [curtainWallCompliance, Bool.and_eq_true, and_assoc]
example : curtainWallCompliance true false true true false false = true := by decide
example : curtainWallCompliance true true true true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市房屋使用安全管理条例»

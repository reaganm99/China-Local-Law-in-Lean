import Std

/- 《南昌市城市道路管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612874b8e932a2
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市城市道路管理条例»

/- 原文
第四十五条　违反本条例规定，擅自占用或者挖掘城市道路的，由城市道路主管部门予以制止并责令限期恢复原状，逾期不恢复原状的，由城市道路主管部门组织代为恢复，费用由责任者承担，并处以城市道路占用费或者挖掘修复费二倍的罚款，但最高不得超过二万元。
-/

/- 违法占挖道路的限期恢复、追偿与罚款。擅自占挖道路应责令恢复，逾期由主管部门代为恢复且责任者承担费用；罚款按占用费或修复费二倍，最高二万元 -/
def roadOccupationFine (baseFee : Nat) : Nat :=
  min (2 * baseFee) 20000

def roadRestorationExpenseDue (unauthorizedActivity expiredDeadline restored : Bool) : Bool :=
  unauthorizedActivity && expiredDeadline && !restored

theorem roadOccupationFineCap :
    roadOccupationFine 8000 = 16000 ∧ roadOccupationFine 12000 = 20000 := by decide

example : roadRestorationExpenseDue true true false = true := by decide
example : roadRestorationExpenseDue true true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市城市道路管理条例»

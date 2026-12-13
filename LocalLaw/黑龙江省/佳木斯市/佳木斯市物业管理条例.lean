import Std

/- 《佳木斯市物业管理条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2024-07-01，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市物业管理条例»

/- 原文
第四十六条　物业管理区域内不得有下列车辆停放行为：
（一）占用公共绿地、公共健身娱乐场地；
（二）堵塞安全出口、疏散通道、消防车通道和其他机动车通道；
（三）影响其他车辆和行人通行；
（四）停放工程车辆和大中型客货车辆，但因公安、消防、抢险、救护等特殊车辆执行公务以及工程建设、设施设备维修等确需停放的临时停车除外。
物业服务企业应当履行车辆停放管理义务，并加强巡查，及时督促违反规定停放的车辆驶离；督促无效的，应当及时报告有关行政主管部门，相关部门应当及时依法处理。
-/

/- 第一款第四项。确需临时停放的公务车辆、工程建设或维修车辆适用例外 -/
def largeVehicleParkingProhibited
    (inManagedArea coveredVehicle temporaryNecessary officialDuty constructionOrRepair : Bool) : Bool :=
  inManagedArea && coveredVehicle &&
    !(temporaryNecessary && (officialDuty || constructionOrRepair))

theorem temporaryOfficialParkingExempt (constructionOrRepair : Bool) :
    largeVehicleParkingProhibited true true true true constructionOrRepair = false := by
  rfl

example : largeVehicleParkingProhibited true true false true false = true := by decide
example : largeVehicleParkingProhibited true true true false true = false := by decide

/- 原文
第六十六条　违反本条例规定，建设单位、物业服务企业、业主委员会未报送备案或者变更备案事项的，由备案实施机关责令限期报送备案，给予警告，可以并处2千元以上5千元以下罚款。
建设单位、物业服务企业、业主委员会违反本条例规定，隐瞒有关情况或者提供虚假资料报送备案的，由备案实施机关责令限期提供真实材料，给予警告，可以并处5千元以上1万元以下罚款。
-/

/- 两款罚款幅度。对未备案及隐瞒或提交虚假资料分别设置可并处的罚款区间 -/
def filingFineAllowed (falseOrConcealedFiling : Bool) (amount : Nat) : Prop :=
  if falseOrConcealedFiling then 5000 ≤ amount ∧ amount ≤ 10000
  else 2000 ≤ amount ∧ amount ≤ 5000

theorem filingFineRangesIntersectAt5000 (amount : Nat)
    (missing : filingFineAllowed false amount) (falseFiling : filingFineAllowed true amount) :
    amount = 5000 :=
  Nat.le_antisymm missing.2 falseFiling.1

example : filingFineAllowed false 5000 ∧ filingFineAllowed true 5000 := by
  unfold filingFineAllowed
  decide

example : ¬ filingFineAllowed true 4999 := by
  unfold filingFineAllowed
  decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市物业管理条例»

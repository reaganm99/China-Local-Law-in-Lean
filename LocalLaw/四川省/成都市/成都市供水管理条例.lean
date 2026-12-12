import Std

/-
《成都市供水管理条例》第三十三条第三款第二句（2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
建模范围　在本款临时停水情形下，连续停水超过 24 小时，供水单位应采取应急供水措施保障基本生活用水。
立法资料 https://www.scspc.gov.cn/chengdu/202506/156351.html
假设两次均属第三款的临时停水。a、b 分别为两次连续停水的准确秒数，之间已实际恢复供水。
是否属于两次独立停水应另行核实。本例不处理单纯降压、其他应急依据，以及及时抢修、通知、报告义务。
-/

namespace LocalLaw.«成都市».«临时停水»

/- 原文 · 第三十三条（全条）
第三十三条　供水单位不得擅自停止供水。
因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。
-/
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega

end LocalLaw.«成都市».«临时停水»

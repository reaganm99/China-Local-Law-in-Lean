import Std

/-
《台州市城乡规划条例》第24条第二款首句（2016年10月28日市人大常委会通过，2016年12月1日省人大常委会批准）
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=54976
建模范围　临时建筑不得超过 3 层，高度不得超过 12 米，也不得开挖地下空间。
限定为本条调整的城市、镇规划区内临时建筑。高度以整数厘米准确输入，层数和开挖情况由外部核定。
本例仅检验三项限制，申请许可、规划影响、到期拆除和清场等另行判断。
-/

namespace LocalLaw.«台州市».«临时建筑»

/- 原文 · 第二十四条（全条）
第二十四条　严格控制临时建设。土地使用权人在城市、镇规划区内进行临时建设的，应当持使用土地的有关证明文件、建设项目相关批准文件、建设工程设计方案等材料向城乡规划主管部门申请核发临时建设工程规划许可证。临时建设影响近期建设规划或者控制性详细规划实施以及交通、市容、安全等的，不得办理临时建设工程规划许可证。
临时建筑不得超过三层，建筑高度不得超过十二米，不得开挖地下空间。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除，并清理场地。
-/
def fits (floors heightCm : Nat) (excavated : Prop) : Prop :=
  floors ≤ 3 ∧ heightCm ≤ 1200 ∧ ¬ excavated

theorem excavationMatters (floors heightCm : Nat) (excavated : Prop)
    (hf : floors ≤ 3) (hh : heightCm ≤ 1200) :
    fits floors heightCm excavated ↔ ¬ excavated := by
  simp [fits, hf, hh]

example : fits 3 1200 False := by simp [fits]
example : ¬ fits 3 1200 True := by simp [fits]
example : ¬ fits 3 1201 False := by simp [fits]
example : ¬ fits 4 1100 False := by simp [fits]

end LocalLaw.«台州市».«临时建筑»

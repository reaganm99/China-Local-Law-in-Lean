import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第十二条（节选）　公民应当遵守下列居民小区文明行为规范：（一）遵守居民公约、文明自律公约和业主管理规约；（二）不在消防通道、共用走道、楼梯间、安全出口处停放车辆、堆放物品、进行棋牌娱乐等妨碍他人正常通行的活动；（三）不得违反用电安全规定私拉电线为电动车充电；（四）不在十二时至十四时、二十二时至次日七时进行产生噪声的房屋装修活动，及时清运装修垃圾；（五）不得擅自改变住房用途从事经营活动；（六）保持建筑物外观整洁，不在阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂影响公共安全或者市容环境的物品；（七）其他维护居民小区文明的行为规范。
逐项履行核对
-/
def check_b0d5e4261d63_12 : Rule := ⟨.duty, "公民应当遵守下列居民小区文明行为规范：", ["遵守居民公约、文明自律公约和业主管理规约", "不在消防通道、共用走道、楼梯间、安全出口处停放车辆、堆放物品、进行棋牌娱乐等妨碍他人正常通行的活动", "不得违反用电安全规定私拉电线为电动车充电", "不在十二时至十四时、二十二时至次日七时进行产生噪声的房屋装修活动，及时清运装修垃圾", "不得擅自改变住房用途从事经营活动", "保持建筑物外观整洁，不在阳台外、窗外、屋顶、平台、外走廊等空间堆放、吊挂影响公共安全或者市容环境的物品", "其他维护居民小区文明的行为规范"]⟩
theorem rule_b0d5e4261d63_12 (e : Evidence) (k : Nat) (s : String) (h : check_b0d5e4261d63_12.items[k]? = some s) :
    (review check_b0d5e4261d63_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b0d5e4261d63_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b0d5e4261d63_12 e k s h, applicable check_b0d5e4261d63_12 e k s h⟩
example : probes check_b0d5e4261d63_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

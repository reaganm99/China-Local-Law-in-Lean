import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十四条（节选）　任何单位和个人不得有下列影响公共停车管理的行为：（一）未按照规定配建公共停车设施或者擅自改变公共停车设施使用性质；（二）违反道路交通安全法律、法规和本规定关于机动车停放、临时停车规定；（三）擅自施划、撤除路内停车泊位或者在道路上和其他公共区域内放置障碍物阻碍机动车停放和通行；（四）法律、法规规定的其他禁止性行为。
逐项禁令核对
-/
def check_9d8a6119fcd8_14 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响公共停车管理的行为：", ["未按照规定配建公共停车设施或者擅自改变公共停车设施使用性质", "违反道路交通安全法律、法规和本规定关于机动车停放、临时停车规定", "擅自施划、撤除路内停车泊位或者在道路上和其他公共区域内放置障碍物阻碍机动车停放和通行", "法律、法规规定的其他禁止性行为"]⟩
theorem rule_9d8a6119fcd8_14 (e : Evidence) (k : Nat) (s : String) (h : check_9d8a6119fcd8_14.items[k]? = some s) :
    (review check_9d8a6119fcd8_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_9d8a6119fcd8_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_9d8a6119fcd8_14 e k s h, applicable check_9d8a6119fcd8_14 e k s h⟩
example : probes check_9d8a6119fcd8_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

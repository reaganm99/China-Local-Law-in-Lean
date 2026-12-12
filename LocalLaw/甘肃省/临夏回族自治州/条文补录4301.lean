import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十七条（节选）　物业服务人不得在物业管理区域内从事下列活动：（一）改变物业共有部分、共用设施设备规划用途；（二）设置营业摊点；（三）许可或者默许他人利用共有部分、共用设施设备从事广告宣传、经营活动；（四）向业主、物业使用人指定装饰装修企业或者强行推销装饰装修材料；（五）擅自提高物业管理相关费用；（六）从事与物业管理服务无关的活动；（七）法律法规或者管理规约禁止的行为。
逐项禁令核对
-/
def check_964f80f2700f_37 : Rule := ⟨.prohibition, "物业服务人不得在物业管理区域内从事下列活动：", ["改变物业共有部分、共用设施设备规划用途", "设置营业摊点", "许可或者默许他人利用共有部分、共用设施设备从事广告宣传、经营活动", "向业主、物业使用人指定装饰装修企业或者强行推销装饰装修材料", "擅自提高物业管理相关费用", "从事与物业管理服务无关的活动", "法律法规或者管理规约禁止的行为"]⟩
theorem rule_964f80f2700f_37 (e : Evidence) (k : Nat) (s : String) (h : check_964f80f2700f_37.items[k]? = some s) :
    (review check_964f80f2700f_37 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_964f80f2700f_37 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_964f80f2700f_37 e k s h, applicable check_964f80f2700f_37 e k s h⟩
example : probes check_964f80f2700f_37 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

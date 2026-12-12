import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第十一条（节选）　农贸市场开办者应当履行下列市容和环境卫生管理责任：（一）配备卫生管理和保洁人员，保持场内环境干净、整洁；（二）配置符合标准的垃圾分类收集容器，对场内垃圾每日及时清空；（三）制止场内违反规定张贴、散发、喷涂广告传单，违反规定涂写、刻画、悬挂、堆放、搭盖等行为；（四）制止场内跨门槛、超摊位、占用公共通道或者区域经营的行为，保持场内通道畅通；（五）法律、法规规定的其他市容和环境卫生管理责任。
逐项履行核对
-/
def check_c26643a69b90_11 : Rule := ⟨.duty, "农贸市场开办者应当履行下列市容和环境卫生管理责任：", ["配备卫生管理和保洁人员，保持场内环境干净、整洁", "配置符合标准的垃圾分类收集容器，对场内垃圾每日及时清空", "制止场内违反规定张贴、散发、喷涂广告传单，违反规定涂写、刻画、悬挂、堆放、搭盖等行为", "制止场内跨门槛、超摊位、占用公共通道或者区域经营的行为，保持场内通道畅通", "法律、法规规定的其他市容和环境卫生管理责任"]⟩
theorem rule_c26643a69b90_11 (e : Evidence) (k : Nat) (s : String) (h : check_c26643a69b90_11.items[k]? = some s) :
    (review check_c26643a69b90_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_c26643a69b90_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_c26643a69b90_11 e k s h, applicable check_c26643a69b90_11 e k s h⟩
example : probes check_c26643a69b90_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第十三条（节选）　在岩画本体和岩画所依附的崖壁禁止实施下列行为:（一）刻划、涂污、损坏画面；（二）用颜料填绘、补绘、添绘岩画；（三）凿刻新的图画、符号及文字；（四）使用强光直接照射画面；（五）擅自搭架临摹岩画；（六）其他损害岩画或者岩画所依附崖壁的行为。
逐项禁令核对
-/
def check_99fabc6ed951_13 : Rule := ⟨.prohibition, "在岩画本体和岩画所依附的崖壁禁止实施下列行为:", ["刻划、涂污、损坏画面", "用颜料填绘、补绘、添绘岩画", "凿刻新的图画、符号及文字", "使用强光直接照射画面", "擅自搭架临摹岩画", "其他损害岩画或者岩画所依附崖壁的行为"]⟩
theorem rule_99fabc6ed951_13 (e : Evidence) (k : Nat) (s : String) (h : check_99fabc6ed951_13.items[k]? = some s) :
    (review check_99fabc6ed951_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_99fabc6ed951_13 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_99fabc6ed951_13 e k s h, applicable check_99fabc6ed951_13 e k s h⟩
example : probes check_99fabc6ed951_13 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第十四条（节选）　在左江花山岩画文化景观保护区域内的山体禁止实施下列行为:（一）在岩画本体所依附崖壁以外的山体岩面新绘、凿刻图画、符号及文字；（二）在岩画依附的山体进行攀岩、探险等活动；（三）在遗产区的山体新建、扩建坟墓；（四）其他危害山体、破坏景观的行为。
逐项禁令核对
-/
def check_99fabc6ed951_14 : Rule := ⟨.prohibition, "在左江花山岩画文化景观保护区域内的山体禁止实施下列行为:", ["在岩画本体所依附崖壁以外的山体岩面新绘、凿刻图画、符号及文字", "在岩画依附的山体进行攀岩、探险等活动", "在遗产区的山体新建、扩建坟墓", "其他危害山体、破坏景观的行为"]⟩
theorem rule_99fabc6ed951_14 (e : Evidence) (k : Nat) (s : String) (h : check_99fabc6ed951_14.items[k]? = some s) :
    (review check_99fabc6ed951_14 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_99fabc6ed951_14 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_99fabc6ed951_14 e k s h, applicable check_99fabc6ed951_14 e k s h⟩
example : probes check_99fabc6ed951_14 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

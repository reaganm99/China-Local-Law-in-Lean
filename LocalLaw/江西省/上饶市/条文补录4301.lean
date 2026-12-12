import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第十条（节选）　保护规划应当以连线、成片方式对婺源传统风貌实施整体保护，包括下列内容：（一）保护原则、保护内容、保护范围；（二）保护名录的分类保护和整治措施；（三）县城的总体城市设计指引；（四）乡镇的功能定位和发展目标；（五）村落空间格局和建筑肌理的管控要求；（六）人居环境的改善措施和防灾措施；（七）其他应当纳入保护规划的内容。
逐项履行核对
-/
def check_fb85eb19f931_10 : Rule := ⟨.duty, "保护规划应当以连线、成片方式对婺源传统风貌实施整体保护，包括下列内容：", ["保护原则、保护内容、保护范围", "保护名录的分类保护和整治措施", "县城的总体城市设计指引", "乡镇的功能定位和发展目标", "村落空间格局和建筑肌理的管控要求", "人居环境的改善措施和防灾措施", "其他应当纳入保护规划的内容"]⟩
theorem rule_fb85eb19f931_10 (e : Evidence) (k : Nat) (s : String) (h : check_fb85eb19f931_10.items[k]? = some s) :
    (review check_fb85eb19f931_10 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_fb85eb19f931_10 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_fb85eb19f931_10 e k s h, applicable check_fb85eb19f931_10 e k s h⟩
example : probes check_fb85eb19f931_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第十九条（节选）　任何单位和个人不得有下列影响燃气安全的行为：（一）侵占、毁损、擅自拆除或者移动燃气设施；（二）毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志；（三）私自排放气瓶内残液或者利用气瓶互相倒灌；（四）阻挠燃气经营者维修、维护作业；（五）改变埋有管道燃气设施的路面承重状况；（六）违反技术规范拆卸、安装、改装燃气燃烧器具；（七）法律、法规规定的其他影响燃气安全的行为。
逐项禁令核对
-/
def check_b5f1390bb0a3_19 : Rule := ⟨.prohibition, "任何单位和个人不得有下列影响燃气安全的行为：", ["侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志", "私自排放气瓶内残液或者利用气瓶互相倒灌", "阻挠燃气经营者维修、维护作业", "改变埋有管道燃气设施的路面承重状况", "违反技术规范拆卸、安装、改装燃气燃烧器具", "法律、法规规定的其他影响燃气安全的行为"]⟩
theorem rule_b5f1390bb0a3_19 (e : Evidence) (k : Nat) (s : String) (h : check_b5f1390bb0a3_19.items[k]? = some s) :
    (review check_b5f1390bb0a3_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b5f1390bb0a3_19 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_b5f1390bb0a3_19 e k s h, applicable check_b5f1390bb0a3_19 e k s h⟩
example : probes check_b5f1390bb0a3_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

end LocalLaw.Supplement

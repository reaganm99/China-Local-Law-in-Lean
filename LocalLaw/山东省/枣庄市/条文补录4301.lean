import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十三条（节选）　工业和信息化部门应当对企业技术改造项目开展下列监督管理：（一）是否按照规定办理核准手续或者将项目信息告知备案机关；（二）是否按照核准、备案的建设地点、规模、内容等进行建设；（三）是否通过投资项目在线审批监管平台，如实、及时报送项目开工建设、建设进度、竣工等基本信息；（四）项目实施过程中发生相关事项变更、开工延期等情形的，是否按照国家和省有关规定向核准机关申请办理变更、延期手续，或者及时告知备案机关；（五）已备案项目是否属于产业政策禁止投资建设或者实行核准管理的项目；（六）法律、法规规定的其他事项。
逐项履行核对
-/
def check_0d83127593f6_33 : Rule := ⟨.duty, "工业和信息化部门应当对企业技术改造项目开展下列监督管理：", ["是否按照规定办理核准手续或者将项目信息告知备案机关", "是否按照核准、备案的建设地点、规模、内容等进行建设", "是否通过投资项目在线审批监管平台，如实、及时报送项目开工建设、建设进度、竣工等基本信息", "项目实施过程中发生相关事项变更、开工延期等情形的，是否按照国家和省有关规定向核准机关申请办理变更、延期手续，或者及时告知备案机关", "已备案项目是否属于产业政策禁止投资建设或者实行核准管理的项目", "法律、法规规定的其他事项"]⟩
theorem rule_0d83127593f6_33 (e : Evidence) (k : Nat) (s : String) (h : check_0d83127593f6_33.items[k]? = some s) :
    (review check_0d83127593f6_33 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_0d83127593f6_33 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_0d83127593f6_33 e k s h, applicable check_0d83127593f6_33 e k s h⟩
example : probes check_0d83127593f6_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

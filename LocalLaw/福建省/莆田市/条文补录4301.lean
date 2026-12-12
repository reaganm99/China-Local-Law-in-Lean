import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十九条（节选）　历史城区、历史文化街区的保护责任人按照市、县（区）人民政府管辖权限确定，履行下列保护责任：（一）落实保护规划要求；（二）保持保护范围传统格局、历史风貌、空间尺度和历史环境要素的完整性；（三）改善优化公共服务、市政交通、城市安全等设施以及人居环境；（四）发掘、展示历史文化和景观价值；（五）组织开展日常巡查，及时处置危害行为；（六）做好防火、防盗、防灾等安全工作；（七）法律、法规规定的其他保护责任。
逐项分工核对
-/
def check_13d559671429_19 : Rule := ⟨.responsibility, "历史城区、历史文化街区的保护责任人按照市、县（区）人民政府管辖权限确定，履行下列保护责任：", ["落实保护规划要求", "保持保护范围传统格局、历史风貌、空间尺度和历史环境要素的完整性", "改善优化公共服务、市政交通、城市安全等设施以及人居环境", "发掘、展示历史文化和景观价值", "组织开展日常巡查，及时处置危害行为", "做好防火、防盗、防灾等安全工作", "法律、法规规定的其他保护责任"]⟩
theorem rule_13d559671429_19 (e : Evidence) (k : Nat) (s : String) (h : check_13d559671429_19.items[k]? = some s) :
    (review check_13d559671429_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_13d559671429_19 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_13d559671429_19 e k s h, applicable check_13d559671429_19 e k s h⟩
example : probes check_13d559671429_19 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement

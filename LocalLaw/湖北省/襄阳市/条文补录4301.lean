import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《襄阳古城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd2c5a3e33
原文节选
第六条（节选）　襄阳古城管理委员会作为市人民政府设立的城墙管理机构，处理城墙保护委员会的日常工作,并履行下列职责：（一）城墙的日常养护与保洁;（二）城墙安全巡查，落实安全防护措施；（三）组织开展城墙保护宣传教育，引导公众参与城墙保护和管理；（四）依法查处破坏城墙的行为；（五）法律、法规规定的其他职责。
逐项分工核对
-/
def check_7613adcc27f1_6 : Rule := ⟨.responsibility, "襄阳古城管理委员会作为市人民政府设立的城墙管理机构，处理城墙保护委员会的日常工作,并履行下列职责：", ["城墙的日常养护与保洁", "城墙安全巡查，落实安全防护措施", "组织开展城墙保护宣传教育，引导公众参与城墙保护和管理", "依法查处破坏城墙的行为", "法律、法规规定的其他职责"]⟩
theorem rule_7613adcc27f1_6 (e : Evidence) (k : Nat) (s : String) (h : check_7613adcc27f1_6.items[k]? = some s) :
    (review check_7613adcc27f1_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_7613adcc27f1_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_7613adcc27f1_6 e k s h, applicable check_7613adcc27f1_6 e k s h⟩
example : probes check_7613adcc27f1_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement

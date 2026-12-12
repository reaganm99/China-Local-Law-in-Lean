import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十九条（节选）　历史文化街区、历史文化名镇、历史文化名村、传统村落和历史地段的保护责任人应当按照保护要求履行下列保护责任：（一）保持保护范围内建筑物、构筑物的传统格局和历史风貌的完整性；（二）开展日常巡查，发现危害行为及时制止；（三）保持保护范围内整洁美观；（四）确保消防、防灾等公共设施、设备的正常使用；（五）法律、法规规定的其他要求。
逐项履行核对
-/
def check_1ee4ce11d046_19 : Rule := ⟨.duty, "历史文化街区、历史文化名镇、历史文化名村、传统村落和历史地段的保护责任人应当按照保护要求履行下列保护责任：", ["保持保护范围内建筑物、构筑物的传统格局和历史风貌的完整性", "开展日常巡查，发现危害行为及时制止", "保持保护范围内整洁美观", "确保消防、防灾等公共设施、设备的正常使用", "法律、法规规定的其他要求"]⟩
theorem rule_1ee4ce11d046_19 (e : Evidence) (k : Nat) (s : String) (h : check_1ee4ce11d046_19.items[k]? = some s) :
    (review check_1ee4ce11d046_19 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ee4ce11d046_19 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ee4ce11d046_19 e k s h, applicable check_1ee4ce11d046_19 e k s h⟩
example : probes check_1ee4ce11d046_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二十条（节选）　历史建筑保护责任人应当按照保护规划要求履行下列保护责任：（一）进行日常维护和修缮，保持原有建筑的外部造型、风貌特征；（二）保障结构安全，协助有关部门确保消防、防灾等公共设施、设备的正常使用，发现险情时及时采取排险措施，并向有关主管部门报告；（三）转让、出租、出借时，书面告知受让人、承租人、使用人对历史建筑的保护责任；（四）法律、法规规定的其他要求。
逐项履行核对
-/
def check_1ee4ce11d046_20 : Rule := ⟨.duty, "历史建筑保护责任人应当按照保护规划要求履行下列保护责任：", ["进行日常维护和修缮，保持原有建筑的外部造型、风貌特征", "保障结构安全，协助有关部门确保消防、防灾等公共设施、设备的正常使用，发现险情时及时采取排险措施，并向有关主管部门报告", "转让、出租、出借时，书面告知受让人、承租人、使用人对历史建筑的保护责任", "法律、法规规定的其他要求"]⟩
theorem rule_1ee4ce11d046_20 (e : Evidence) (k : Nat) (s : String) (h : check_1ee4ce11d046_20.items[k]? = some s) :
    (review check_1ee4ce11d046_20 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1ee4ce11d046_20 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1ee4ce11d046_20 e k s h, applicable check_1ee4ce11d046_20 e k s h⟩
example : probes check_1ee4ce11d046_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

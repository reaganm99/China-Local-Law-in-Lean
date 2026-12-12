import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十三条（节选）　历史文化街区、名镇、名村的保护责任人应当履行下列责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时制止危害历史文化街区、名镇、名村的行为，并向有关行政主管部门报告；（三）保持保护范围内整洁美观;（四）协助有关部门确保消防、防灾等公共设施、设备的正常使用；（五）法律、法规规定的其他责任。
逐项履行核对
-/
def check_4b5aa0d8d87f_23 : Rule := ⟨.duty, "历史文化街区、名镇、名村的保护责任人应当履行下列责任：", ["保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，及时制止危害历史文化街区、名镇、名村的行为，并向有关行政主管部门报告", "保持保护范围内整洁美观", "协助有关部门确保消防、防灾等公共设施、设备的正常使用", "法律、法规规定的其他责任"]⟩
theorem rule_4b5aa0d8d87f_23 (e : Evidence) (k : Nat) (s : String) (h : check_4b5aa0d8d87f_23.items[k]? = some s) :
    (review check_4b5aa0d8d87f_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_4b5aa0d8d87f_23 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_4b5aa0d8d87f_23 e k s h, applicable check_4b5aa0d8d87f_23 e k s h⟩
example : probes check_4b5aa0d8d87f_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

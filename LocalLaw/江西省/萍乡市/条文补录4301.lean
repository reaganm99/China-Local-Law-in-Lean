import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《萍乡市山口岩水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
原文节选
第六条（节选）　山口岩水库管理机构负责饮用水水源保护的日常管理工作，履行下列主要职责：（一）负责饮用水水源保护范围内的日常巡查工作；（二）负责山口岩水库保洁及内源污染治理；（三）负责山口岩水库智慧化管理平台建设；（四）向社会公开饮用水水源污染的举报渠道。
逐项分工核对
-/
def check_14375d131758_6 : Rule := ⟨.responsibility, "山口岩水库管理机构负责饮用水水源保护的日常管理工作，履行下列主要职责：", ["负责饮用水水源保护范围内的日常巡查工作", "负责山口岩水库保洁及内源污染治理", "负责山口岩水库智慧化管理平台建设", "向社会公开饮用水水源污染的举报渠道"]⟩
theorem rule_14375d131758_6 (e : Evidence) (k : Nat) (s : String) (h : check_14375d131758_6.items[k]? = some s) :
    (review check_14375d131758_6 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_14375d131758_6 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_14375d131758_6 e k s h, applicable check_14375d131758_6 e k s h⟩
example : probes check_14375d131758_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第八条（节选）　市、县（区）人民政府应当会同株洲市同级人民政府推动萍水河—渌水水运高质量发展，做好下列工作：（一）开展航道项目研究论证，推进纳入国家水运发展规划；（二）推动航道项目实施；（三）改善通航条件；（四）保护航道安全。
逐项履行核对
-/
def check_b17670554fed_8 : Rule := ⟨.duty, "市、县（区）人民政府应当会同株洲市同级人民政府推动萍水河—渌水水运高质量发展，做好下列工作：", ["开展航道项目研究论证，推进纳入国家水运发展规划", "推动航道项目实施", "改善通航条件", "保护航道安全"]⟩
theorem rule_b17670554fed_8 (e : Evidence) (k : Nat) (s : String) (h : check_b17670554fed_8.items[k]? = some s) :
    (review check_b17670554fed_8 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_b17670554fed_8 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_b17670554fed_8 e k s h, applicable check_b17670554fed_8 e k s h⟩
example : probes check_b17670554fed_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

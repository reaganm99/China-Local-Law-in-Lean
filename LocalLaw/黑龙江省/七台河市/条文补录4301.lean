import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十八条（节选）　公园管理单位应当履行下列职责：（一）依据规划和有关规范对公园进行维护和管理;（二）建立健全城市公园管理制度;（三）制定突发事件应急预案和防灾避险预案；（四）保持公园设备设施、园林景观和园容园貌良好；（五）负责公园内游憩健身、文化娱乐及商业配套服务等活动的管理和规范；（六）制止破坏公园设施、景观和违反法律、法规及公序良俗的行为，维持正常游览秩序；（七）鼓励、支持并引导社会组织和个人参与城市公园管理服务活动；（八）建立健全城市公园档案，并予以妥善保存；（九）其他应当履行的职责。
逐项履行核对
-/
def check_8541475737e4_18 : Rule := ⟨.duty, "公园管理单位应当履行下列职责：", ["依据规划和有关规范对公园进行维护和管理", "建立健全城市公园管理制度", "制定突发事件应急预案和防灾避险预案", "保持公园设备设施、园林景观和园容园貌良好", "负责公园内游憩健身、文化娱乐及商业配套服务等活动的管理和规范", "制止破坏公园设施、景观和违反法律、法规及公序良俗的行为，维持正常游览秩序", "鼓励、支持并引导社会组织和个人参与城市公园管理服务活动", "建立健全城市公园档案，并予以妥善保存", "其他应当履行的职责"]⟩
theorem rule_8541475737e4_18 (e : Evidence) (k : Nat) (s : String) (h : check_8541475737e4_18.items[k]? = some s) :
    (review check_8541475737e4_18 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8541475737e4_18 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_8541475737e4_18 e k s h, applicable check_8541475737e4_18 e k s h⟩
example : probes check_8541475737e4_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

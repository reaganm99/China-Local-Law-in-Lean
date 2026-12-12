import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第十一条（节选）　市、县（区）人民政府及其有关主管部门应当加强对茶产业发展的政策扶持，做好下列茶产业发展服务保障工作：（一）加大有关茶产业基础性研究投入，推进茶产业科技创新和成果应用，提升茶产业可持续发展能力和水平；（二）建立健全茶树种质资源库，支持选育和推广高抗、优质、特色茶树新品种，培育和发展茶苗产业；（三）设立茶叶技术推广机构，承担本地茶产业发展所需的关键性技术的推广和示范等公益性职责，为茶叶生产经营主体提供无偿农业技术服务；（四）建立科技创新与成果转化机制，鼓励茶叶生产经营主体与科研机构开展茶叶生产加工技术、设备的研发和推广。
逐项履行核对
-/
def check_11821b26a3c3_11 : Rule := ⟨.duty, "市、县（区）人民政府及其有关主管部门应当加强对茶产业发展的政策扶持，做好下列茶产业发展服务保障工作：", ["加大有关茶产业基础性研究投入，推进茶产业科技创新和成果应用，提升茶产业可持续发展能力和水平", "建立健全茶树种质资源库，支持选育和推广高抗、优质、特色茶树新品种，培育和发展茶苗产业", "设立茶叶技术推广机构，承担本地茶产业发展所需的关键性技术的推广和示范等公益性职责，为茶叶生产经营主体提供无偿农业技术服务", "建立科技创新与成果转化机制，鼓励茶叶生产经营主体与科研机构开展茶叶生产加工技术、设备的研发和推广"]⟩
theorem rule_11821b26a3c3_11 (e : Evidence) (k : Nat) (s : String) (h : check_11821b26a3c3_11.items[k]? = some s) :
    (review check_11821b26a3c3_11 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_11821b26a3c3_11 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_11821b26a3c3_11 e k s h, applicable check_11821b26a3c3_11 e k s h⟩
example : probes check_11821b26a3c3_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

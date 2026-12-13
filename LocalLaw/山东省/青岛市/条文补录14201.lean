import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第十八条（节选）　区（市）人力资源和社会保障行政部门对劳动保障监察管辖发生争议的，由争议各方协商解决；协商不成的，报请市人力资源和社会保障行政部门指定管辖。
两处明示条件及对应事项核对
-/
def check_fd76a97fb452_18 : Rule :=
  ⟨"区（市）人力资源和社会保障行政部门对劳动保障监察管辖发生争议的", "由争议各方协商解决", "协商不成的", "报请市人力资源和社会保障行政部门指定管辖", .independent⟩
theorem rule_fd76a97fb452_18 (e : Evidence) :
    ((review check_fd76a97fb452_18 e).1 = .refer check_fd76a97fb452_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd76a97fb452_18.first = .yes) ∧
    ((review check_fd76a97fb452_18 e).2 = .refer check_fd76a97fb452_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fd76a97fb452_18.second = .yes ∧ additional check_fd76a97fb452_18 e = .yes) :=
  review_iff check_fd76a97fb452_18 e
set_option maxRecDepth 4096 in
example : tests check_fd76a97fb452_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

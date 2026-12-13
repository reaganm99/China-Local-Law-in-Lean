import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第二十二条（节选）　前期物业服务期满后，已成立业主大会的，由业主大会选聘物业服务企业；未成立业主大会的，由街道办事处或者乡镇人民政府依法组织业主自行或者聘请物业服务企业实施物业管理。
两处明示条件及对应事项核对
-/
def check_07db8bafcc31_22 : Rule :=
  ⟨"前期物业服务期满后，已成立业主大会的", "由业主大会选聘物业服务企业", "未成立业主大会的", "由街道办事处或者乡镇人民政府依法组织业主自行或者聘请物业服务企业实施物业管理", .independent⟩
theorem rule_07db8bafcc31_22 (e : Evidence) :
    ((review check_07db8bafcc31_22 e).1 = .refer check_07db8bafcc31_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07db8bafcc31_22.first = .yes) ∧
    ((review check_07db8bafcc31_22 e).2 = .refer check_07db8bafcc31_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_07db8bafcc31_22.second = .yes ∧ additional check_07db8bafcc31_22 e = .yes) :=
  review_iff check_07db8bafcc31_22 e
set_option maxRecDepth 4096 in
example : tests check_07db8bafcc31_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

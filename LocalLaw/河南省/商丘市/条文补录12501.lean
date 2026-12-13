import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，依照其规定执行；法律、法规未规定法律责任的，依照本条例规定执行。
两处明示条件及对应事项核对
-/
def check_a6c9aa1e22f1_41 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已规定法律责任的", "依照其规定执行", "法律、法规未规定法律责任的", "依照本条例规定执行", .independent⟩
theorem rule_a6c9aa1e22f1_41 (e : Evidence) :
    ((review check_a6c9aa1e22f1_41 e).1 = .refer check_a6c9aa1e22f1_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6c9aa1e22f1_41.first = .yes) ∧
    ((review check_a6c9aa1e22f1_41 e).2 = .refer check_a6c9aa1e22f1_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a6c9aa1e22f1_41.second = .yes ∧ additional check_a6c9aa1e22f1_41 e = .yes) :=
  review_iff check_a6c9aa1e22f1_41 e
set_option maxRecDepth 4096 in
example : tests check_a6c9aa1e22f1_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

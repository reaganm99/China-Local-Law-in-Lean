import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第九条（节选）　城市公共设施和道路交通、市容环卫、环境保护、园林绿化等公共事务、秩序的管理活动，相关法律法规已作规定的，依照其规定进行管理；法律法规未作规定的，依照本条例进行管理。
两处明示条件及对应事项核对
-/
def check_936d43f730bf_9 : Rule :=
  ⟨"城市公共设施和道路交通、市容环卫、环境保护、园林绿化等公共事务、秩序的管理活动，相关法律法规已作规定的", "依照其规定进行管理", "法律法规未作规定的", "依照本条例进行管理", .independent⟩
theorem rule_936d43f730bf_9 (e : Evidence) :
    ((review check_936d43f730bf_9 e).1 = .refer check_936d43f730bf_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_936d43f730bf_9.first = .yes) ∧
    ((review check_936d43f730bf_9 e).2 = .refer check_936d43f730bf_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_936d43f730bf_9.second = .yes ∧ additional check_936d43f730bf_9 e = .yes) :=
  review_iff check_936d43f730bf_9 e
set_option maxRecDepth 4096 in
example : tests check_936d43f730bf_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第十七条（节选）　热线工作机构审核后，理由成立的，重新进行派单；理由不成立的，退回继续办理。
两处明示条件及对应事项核对
-/
def check_fab52d7cb7af_17 : Rule :=
  ⟨"热线工作机构审核后，理由成立的", "重新进行派单", "理由不成立的", "退回继续办理", .independent⟩
theorem rule_fab52d7cb7af_17 (e : Evidence) :
    ((review check_fab52d7cb7af_17 e).1 = .refer check_fab52d7cb7af_17.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fab52d7cb7af_17.first = .yes) ∧
    ((review check_fab52d7cb7af_17 e).2 = .refer check_fab52d7cb7af_17.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_fab52d7cb7af_17.second = .yes ∧ additional check_fab52d7cb7af_17 e = .yes) :=
  review_iff check_fab52d7cb7af_17 e
set_option maxRecDepth 4096 in
example : tests check_fab52d7cb7af_17 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

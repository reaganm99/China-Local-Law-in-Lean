import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第三十一条（节选）　依法征收拆除的建筑物中留存的雕刻、壁画、建筑构件等，具有文物收藏价值的，由县文化旅游主管部门指定的文物收藏单位收藏；具有利用价值的，由县人民政府指定的单位负责回收利用。
两处明示条件及对应事项核对
-/
def check_f75aaeb10db0_31 : Rule :=
  ⟨"依法征收拆除的建筑物中留存的雕刻、壁画、建筑构件等，具有文物收藏价值的", "由县文化旅游主管部门指定的文物收藏单位收藏", "具有利用价值的", "由县人民政府指定的单位负责回收利用", .independent⟩
theorem rule_f75aaeb10db0_31 (e : Evidence) :
    ((review check_f75aaeb10db0_31 e).1 = .refer check_f75aaeb10db0_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f75aaeb10db0_31.first = .yes) ∧
    ((review check_f75aaeb10db0_31 e).2 = .refer check_f75aaeb10db0_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f75aaeb10db0_31.second = .yes ∧ additional check_f75aaeb10db0_31 e = .yes) :=
  review_iff check_f75aaeb10db0_31 e
set_option maxRecDepth 4096 in
example : tests check_f75aaeb10db0_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

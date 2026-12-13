import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第十一条（节选）　停车设施用地符合《划拨用地目录》的，可采取划拨方式供地；不符合的，应采取有偿使用方式公开出让，鼓励采取长期租赁、先租后让等方式供地。
两处明示条件及对应事项核对
-/
def check_7715a93d7ca0_11 : Rule :=
  ⟨"停车设施用地符合《划拨用地目录》的", "可采取划拨方式供地", "不符合的", "应采取有偿使用方式公开出让，鼓励采取长期租赁、先租后让等方式供地", .independent⟩
theorem rule_7715a93d7ca0_11 (e : Evidence) :
    ((review check_7715a93d7ca0_11 e).1 = .refer check_7715a93d7ca0_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7715a93d7ca0_11.first = .yes) ∧
    ((review check_7715a93d7ca0_11 e).2 = .refer check_7715a93d7ca0_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7715a93d7ca0_11.second = .yes ∧ additional check_7715a93d7ca0_11 e = .yes) :=
  review_iff check_7715a93d7ca0_11 e
set_option maxRecDepth 4096 in
example : tests check_7715a93d7ca0_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

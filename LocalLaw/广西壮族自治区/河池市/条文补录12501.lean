import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第五十九条（节选）　需要对地方性法规进行解释的，由常务委员会法制工作机构会同有关专门委员会研究拟订法规解释草案，由主任会议决定提请常务委员会审议；不需要进行解释的，由常务委员会法制工作机构研究拟订不予解释的意见，由主任会议决定答复要求人。
两处明示条件及对应事项核对
-/
def check_905f717b5231_59 : Rule :=
  ⟨"需要对地方性法规进行解释的", "由常务委员会法制工作机构会同有关专门委员会研究拟订法规解释草案，由主任会议决定提请常务委员会审议", "不需要进行解释的", "由常务委员会法制工作机构研究拟订不予解释的意见，由主任会议决定答复要求人", .independent⟩
theorem rule_905f717b5231_59 (e : Evidence) :
    ((review check_905f717b5231_59 e).1 = .refer check_905f717b5231_59.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_905f717b5231_59.first = .yes) ∧
    ((review check_905f717b5231_59 e).2 = .refer check_905f717b5231_59.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_905f717b5231_59.second = .yes ∧ additional check_905f717b5231_59 e = .yes) :=
  review_iff check_905f717b5231_59 e
set_option maxRecDepth 4096 in
example : tests check_905f717b5231_59 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

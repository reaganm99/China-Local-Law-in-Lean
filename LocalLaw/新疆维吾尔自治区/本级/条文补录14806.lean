import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第三十一条（节选）　未设立住宅专项维修资金或者资金不足的，由业主按照约定承担；没有约定或者约定不明确的，由业主按照房屋权属证书登记面积占建筑物总面积的比例分摊。
两处明示条件及对应事项核对
-/
def check_a2e0db76f97d_31 : Rule :=
  ⟨"未设立住宅专项维修资金或者资金不足的", "由业主按照约定承担", "没有约定或者约定不明确的", "由业主按照房屋权属证书登记面积占建筑物总面积的比例分摊", .independent⟩
theorem rule_a2e0db76f97d_31 (e : Evidence) :
    ((review check_a2e0db76f97d_31 e).1 = .refer check_a2e0db76f97d_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a2e0db76f97d_31.first = .yes) ∧
    ((review check_a2e0db76f97d_31 e).2 = .refer check_a2e0db76f97d_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a2e0db76f97d_31.second = .yes ∧ additional check_a2e0db76f97d_31 e = .yes) :=
  review_iff check_a2e0db76f97d_31 e
set_option maxRecDepth 4096 in
example : tests check_a2e0db76f97d_31 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

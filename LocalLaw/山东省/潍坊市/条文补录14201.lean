import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十七条（节选）　维修、更新和改造共用部位、共用设施设备，需要使用专项维修资金的，维修、更新和改造费用由相关业主按照约定分摊；没有约定或者约定不明确的，按照各自专有部分面积所占比例分摊。
两处明示条件及对应事项核对
-/
def check_979647aa11db_67 : Rule :=
  ⟨"维修、更新和改造共用部位、共用设施设备，需要使用专项维修资金的", "维修、更新和改造费用由相关业主按照约定分摊", "没有约定或者约定不明确的", "按照各自专有部分面积所占比例分摊", .independent⟩
theorem rule_979647aa11db_67 (e : Evidence) :
    ((review check_979647aa11db_67 e).1 = .refer check_979647aa11db_67.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_979647aa11db_67.first = .yes) ∧
    ((review check_979647aa11db_67 e).2 = .refer check_979647aa11db_67.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_979647aa11db_67.second = .yes ∧ additional check_979647aa11db_67 e = .yes) :=
  review_iff check_979647aa11db_67 e
set_option maxRecDepth 4096 in
example : tests check_979647aa11db_67 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

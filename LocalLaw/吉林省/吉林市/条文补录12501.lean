import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十六条（节选）　商品房已办理入住手续的，热费由房屋买受人交纳；未办理入住手续的，热费由建设单位交纳。
两处明示条件及对应事项核对
-/
def check_2e87e7ba3a0c_36 : Rule :=
  ⟨"商品房已办理入住手续的", "热费由房屋买受人交纳", "未办理入住手续的", "热费由建设单位交纳", .independent⟩
theorem rule_2e87e7ba3a0c_36 (e : Evidence) :
    ((review check_2e87e7ba3a0c_36 e).1 = .refer check_2e87e7ba3a0c_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2e87e7ba3a0c_36.first = .yes) ∧
    ((review check_2e87e7ba3a0c_36 e).2 = .refer check_2e87e7ba3a0c_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2e87e7ba3a0c_36.second = .yes ∧ additional check_2e87e7ba3a0c_36 e = .yes) :=
  review_iff check_2e87e7ba3a0c_36 e
set_option maxRecDepth 4096 in
example : tests check_2e87e7ba3a0c_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第九条（节选）　绿地总面积五百平方米至两千平方米的，绿化规划须报区城市园林绿化行政主管部门审查；绿地总面积超过两千平方米的，须报市城市园林绿化行政主管部门审查。
两处明示条件及对应事项核对
-/
def check_64316005f936_9 : Rule :=
  ⟨"绿地总面积五百平方米至两千平方米的", "绿化规划须报区城市园林绿化行政主管部门审查", "绿地总面积超过两千平方米的", "须报市城市园林绿化行政主管部门审查", .independent⟩
theorem rule_64316005f936_9 (e : Evidence) :
    ((review check_64316005f936_9 e).1 = .refer check_64316005f936_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_64316005f936_9.first = .yes) ∧
    ((review check_64316005f936_9 e).2 = .refer check_64316005f936_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_64316005f936_9.second = .yes ∧ additional check_64316005f936_9 e = .yes) :=
  review_iff check_64316005f936_9 e
set_option maxRecDepth 4096 in
example : tests check_64316005f936_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《徐州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc520e274d7a
原文节选
第二十四条（节选）　政府有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的，由同级工会或者上级工会提请所在行政部门责令改正；情节严重的，依法给予处分。
程度条件与前段情形分开核对
-/
def check_48f8df0f15a1_24 : Rule :=
  ⟨"政府有关行政部门的工作人员违反本条例的规定，妨碍工会劳动法律监督工作的", "由同级工会或者上级工会提请所在行政部门责令改正", "情节严重的", "依法给予处分", .degree⟩
theorem rule_48f8df0f15a1_24 (e : Evidence) :
    ((review check_48f8df0f15a1_24 e).1 = .refer check_48f8df0f15a1_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48f8df0f15a1_24.first = .yes) ∧
    ((review check_48f8df0f15a1_24 e).2 = .refer check_48f8df0f15a1_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_48f8df0f15a1_24.second = .yes ∧ additional check_48f8df0f15a1_24 e = .yes) :=
  review_iff check_48f8df0f15a1_24 e
set_option maxRecDepth 4096 in
example : tests check_48f8df0f15a1_24 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
原文节选
第二十六条（节选）　电梯保修期满后的更新、改造、修理费用，已建立住宅专项维修资金的，按照住宅专项维修资金的有关规定执行；无住宅专项维修资金的，由电梯所有权人承担。
两处明示条件及对应事项核对
-/
def check_5df0436db855_26 : Rule :=
  ⟨"电梯保修期满后的更新、改造、修理费用，已建立住宅专项维修资金的", "按照住宅专项维修资金的有关规定执行", "无住宅专项维修资金的", "由电梯所有权人承担", .independent⟩
theorem rule_5df0436db855_26 (e : Evidence) :
    ((review check_5df0436db855_26 e).1 = .refer check_5df0436db855_26.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5df0436db855_26.first = .yes) ∧
    ((review check_5df0436db855_26 e).2 = .refer check_5df0436db855_26.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5df0436db855_26.second = .yes ∧ additional check_5df0436db855_26 e = .yes) :=
  review_iff check_5df0436db855_26 e
set_option maxRecDepth 4096 in
example : tests check_5df0436db855_26 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

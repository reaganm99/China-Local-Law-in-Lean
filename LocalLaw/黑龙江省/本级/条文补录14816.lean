import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三十五条（节选）　从事遗体和眼角膜捐献登记、接受工作的人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育；情节严重的，由有关部门给予处分。
程度条件与前段情形分开核对
-/
def check_2890d68474e8_35 : Rule :=
  ⟨"从事遗体和眼角膜捐献登记、接受工作的人员违反本条例规定的", "由其所在单位或者上级主管部门给予批评教育", "情节严重的", "由有关部门给予处分", .degree⟩
theorem rule_2890d68474e8_35 (e : Evidence) :
    ((review check_2890d68474e8_35 e).1 = .refer check_2890d68474e8_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2890d68474e8_35.first = .yes) ∧
    ((review check_2890d68474e8_35 e).2 = .refer check_2890d68474e8_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2890d68474e8_35.second = .yes ∧ additional check_2890d68474e8_35 e = .yes) :=
  review_iff check_2890d68474e8_35 e
set_option maxRecDepth 4096 in
example : tests check_2890d68474e8_35 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第四十二条（节选）　违反本条例规定，保护单位未履行保护责任的，由文化主管部门责令改正；逾期未改正的，取消其保护单位资格，并责令返还项目保护经费。
后续条件和初始情形分开核对
-/
def check_6ca64c738f2d_42 : Rule :=
  ⟨"违反本条例规定，保护单位未履行保护责任的", "由文化主管部门责令改正", "逾期未改正的", "取消其保护单位资格，并责令返还项目保护经费", .later⟩
theorem rule_6ca64c738f2d_42 (e : Evidence) :
    ((review check_6ca64c738f2d_42 e).1 = .refer check_6ca64c738f2d_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ca64c738f2d_42.first = .yes) ∧
    ((review check_6ca64c738f2d_42 e).2 = .refer check_6ca64c738f2d_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_6ca64c738f2d_42.second = .yes ∧ additional check_6ca64c738f2d_42 e = .yes) :=
  review_iff check_6ca64c738f2d_42 e
set_option maxRecDepth 4096 in
example : tests check_6ca64c738f2d_42 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

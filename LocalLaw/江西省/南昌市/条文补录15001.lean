import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第二十条（节选）　单位或者个人开办建设项目造成水土流失的，应当负责治理，并按照批准的水土保持方案确定预算，在基本建设投资或者生产费用中专项列支水土流失防治费；因技术等原因无力治理的，应当按项目审批权限向水行政主管部门交纳水土流失防治费，由水行政主管部门组织治理。
两处明示条件及对应事项核对
-/
def check_57e9a59c4355_20 : Rule :=
  ⟨"单位或者个人开办建设项目造成水土流失的", "应当负责治理，并按照批准的水土保持方案确定预算，在基本建设投资或者生产费用中专项列支水土流失防治费", "因技术等原因无力治理的", "应当按项目审批权限向水行政主管部门交纳水土流失防治费，由水行政主管部门组织治理", .independent⟩
theorem rule_57e9a59c4355_20 (e : Evidence) :
    ((review check_57e9a59c4355_20 e).1 = .refer check_57e9a59c4355_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57e9a59c4355_20.first = .yes) ∧
    ((review check_57e9a59c4355_20 e).2 = .refer check_57e9a59c4355_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_57e9a59c4355_20.second = .yes ∧ additional check_57e9a59c4355_20 e = .yes) :=
  review_iff check_57e9a59c4355_20 e
set_option maxRecDepth 4096 in
example : tests check_57e9a59c4355_20 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第二十八条（节选）　因特殊情况需要跨县、区入学的，由接收地的县、区教育主管部门批准；如有异议的，由市教育主管部门决定。
两处明示条件及对应事项核对
-/
def check_608bec242744_28 : Rule :=
  ⟨"因特殊情况需要跨县、区入学的", "由接收地的县、区教育主管部门批准", "如有异议的", "由市教育主管部门决定", .independent⟩
theorem rule_608bec242744_28 (e : Evidence) :
    ((review check_608bec242744_28 e).1 = .refer check_608bec242744_28.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_608bec242744_28.first = .yes) ∧
    ((review check_608bec242744_28 e).2 = .refer check_608bec242744_28.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_608bec242744_28.second = .yes ∧ additional check_608bec242744_28 e = .yes) :=
  review_iff check_608bec242744_28 e
set_option maxRecDepth 4096 in
example : tests check_608bec242744_28 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

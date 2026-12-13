import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第三十五条（节选）　建设单位进行工程建设时发现废弃地下管线，能够确定管线权属单位的，应当向管线行业主管部门报告，由管线行业主管部门责令管线权属单位进行处理；不能确定管线权属单位的，应当向地下管线综合管理部门报告，经地下管线综合管理部门组织查明其权属情况后，由相应主管部门依法处置。
两处明示条件及对应事项核对
-/
def check_365cc74902ec_35 : Rule :=
  ⟨"建设单位进行工程建设时发现废弃地下管线，能够确定管线权属单位的", "应当向管线行业主管部门报告，由管线行业主管部门责令管线权属单位进行处理", "不能确定管线权属单位的", "应当向地下管线综合管理部门报告，经地下管线综合管理部门组织查明其权属情况后，由相应主管部门依法处置", .independent⟩
theorem rule_365cc74902ec_35 (e : Evidence) :
    ((review check_365cc74902ec_35 e).1 = .refer check_365cc74902ec_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_365cc74902ec_35.first = .yes) ∧
    ((review check_365cc74902ec_35 e).2 = .refer check_365cc74902ec_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_365cc74902ec_35.second = .yes ∧ additional check_365cc74902ec_35 e = .yes) :=
  review_iff check_365cc74902ec_35 e
set_option maxRecDepth 4096 in
example : tests check_365cc74902ec_35 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

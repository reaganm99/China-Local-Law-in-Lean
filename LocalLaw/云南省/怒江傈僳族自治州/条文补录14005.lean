import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第四十一条（节选）　公民、法人和其他组织在申报非物质文化遗产代表性项目或者代表性传承人的过程中弄虚作假的，由文化行政主管部门取消其参评资格；已被评定、认定为非物质文化遗产代表性项目或者代表性传承人的，取消其资格。
两处明示条件及对应事项核对
-/
def check_008e04bcb31b_41 : Rule :=
  ⟨"公民、法人和其他组织在申报非物质文化遗产代表性项目或者代表性传承人的过程中弄虚作假的", "由文化行政主管部门取消其参评资格", "已被评定、认定为非物质文化遗产代表性项目或者代表性传承人的", "取消其资格", .independent⟩
theorem rule_008e04bcb31b_41 (e : Evidence) :
    ((review check_008e04bcb31b_41 e).1 = .refer check_008e04bcb31b_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_008e04bcb31b_41.first = .yes) ∧
    ((review check_008e04bcb31b_41 e).2 = .refer check_008e04bcb31b_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_008e04bcb31b_41.second = .yes ∧ additional check_008e04bcb31b_41 e = .yes) :=
  review_iff check_008e04bcb31b_41 e
set_option maxRecDepth 4096 in
example : tests check_008e04bcb31b_41 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

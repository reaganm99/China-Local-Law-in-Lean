import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第六十六条（节选）　违反本条例第十六条第二款、第三十七条规定的，城镇管理主管部门应当责令限期拆除，恢复原状；逾期未拆除的，依法强制拆除。
后续条件和初始情形分开核对
-/
def check_0a398d4df8c8_66 : Rule :=
  ⟨"违反本条例第十六条第二款、第三十七条规定的", "城镇管理主管部门应当责令限期拆除，恢复原状", "逾期未拆除的", "依法强制拆除", .later⟩
theorem rule_0a398d4df8c8_66 (e : Evidence) :
    ((review check_0a398d4df8c8_66 e).1 = .refer check_0a398d4df8c8_66.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0a398d4df8c8_66.first = .yes) ∧
    ((review check_0a398d4df8c8_66 e).2 = .refer check_0a398d4df8c8_66.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0a398d4df8c8_66.second = .yes ∧ additional check_0a398d4df8c8_66 e = .yes) :=
  review_iff check_0a398d4df8c8_66 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_66 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

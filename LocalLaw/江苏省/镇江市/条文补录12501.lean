import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第九条（节选）　房屋所有权人下落不明或者房屋权属不清的，房屋使用人先行承担房屋安全责任；没有房屋使用人的，房屋管理人先行承担房屋安全责任。
两处明示条件及对应事项核对
-/
def check_c5fafa6f8ab2_9 : Rule :=
  ⟨"房屋所有权人下落不明或者房屋权属不清的", "房屋使用人先行承担房屋安全责任", "没有房屋使用人的", "房屋管理人先行承担房屋安全责任", .independent⟩
theorem rule_c5fafa6f8ab2_9 (e : Evidence) :
    ((review check_c5fafa6f8ab2_9 e).1 = .refer check_c5fafa6f8ab2_9.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c5fafa6f8ab2_9.first = .yes) ∧
    ((review check_c5fafa6f8ab2_9 e).2 = .refer check_c5fafa6f8ab2_9.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_c5fafa6f8ab2_9.second = .yes ∧ additional check_c5fafa6f8ab2_9 e = .yes) :=
  review_iff check_c5fafa6f8ab2_9 e
set_option maxRecDepth 4096 in
example : tests check_c5fafa6f8ab2_9 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

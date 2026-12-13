import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第十条（节选）　房屋所有权人下落不明或者房屋权属不清的，房屋使用人先行承担房屋使用安全责任；没有房屋使用人的，管理单位先行承担房屋使用安全责任。
两处明示条件及对应事项核对
-/
def check_5d58f81c4c83_10 : Rule :=
  ⟨"房屋所有权人下落不明或者房屋权属不清的", "房屋使用人先行承担房屋使用安全责任", "没有房屋使用人的", "管理单位先行承担房屋使用安全责任", .independent⟩
theorem rule_5d58f81c4c83_10 (e : Evidence) :
    ((review check_5d58f81c4c83_10 e).1 = .refer check_5d58f81c4c83_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5d58f81c4c83_10.first = .yes) ∧
    ((review check_5d58f81c4c83_10 e).2 = .refer check_5d58f81c4c83_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5d58f81c4c83_10.second = .yes ∧ additional check_5d58f81c4c83_10 e = .yes) :=
  review_iff check_5d58f81c4c83_10 e
set_option maxRecDepth 4096 in
example : tests check_5d58f81c4c83_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

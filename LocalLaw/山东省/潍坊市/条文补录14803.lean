import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第三十三条（节选）　未设立住宅专项维修资金或者专项维修资金不足的，由业主按照约定承担；没有约定或者约定不明确的，按照业主专有部分面积所占比例确定。
两处明示条件及对应事项核对
-/
def check_7e65bc0b89c6_33 : Rule :=
  ⟨"未设立住宅专项维修资金或者专项维修资金不足的", "由业主按照约定承担", "没有约定或者约定不明确的", "按照业主专有部分面积所占比例确定", .independent⟩
theorem rule_7e65bc0b89c6_33 (e : Evidence) :
    ((review check_7e65bc0b89c6_33 e).1 = .refer check_7e65bc0b89c6_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7e65bc0b89c6_33.first = .yes) ∧
    ((review check_7e65bc0b89c6_33 e).2 = .refer check_7e65bc0b89c6_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7e65bc0b89c6_33.second = .yes ∧ additional check_7e65bc0b89c6_33 e = .yes) :=
  review_iff check_7e65bc0b89c6_33 e
set_option maxRecDepth 4096 in
example : tests check_7e65bc0b89c6_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

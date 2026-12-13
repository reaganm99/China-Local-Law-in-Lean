import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第二十条（节选）　违反本条例第十条第二款规定的，由县级人民政府林业行政主管部门责令限期恢复原状；逾期不恢复原状的，由县级人民政府林业行政主管部门代为恢复，所需费用由违法者支付。
后续条件和初始情形分开核对
-/
def check_10e42e71b973_20 : Rule :=
  ⟨"违反本条例第十条第二款规定的", "由县级人民政府林业行政主管部门责令限期恢复原状", "逾期不恢复原状的", "由县级人民政府林业行政主管部门代为恢复，所需费用由违法者支付", .later⟩
theorem rule_10e42e71b973_20 (e : Evidence) :
    ((review check_10e42e71b973_20 e).1 = .refer check_10e42e71b973_20.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_10e42e71b973_20.first = .yes) ∧
    ((review check_10e42e71b973_20 e).2 = .refer check_10e42e71b973_20.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_10e42e71b973_20.second = .yes ∧ additional check_10e42e71b973_20 e = .yes) :=
  review_iff check_10e42e71b973_20 e
set_option maxRecDepth 4096 in
example : tests check_10e42e71b973_20 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十四条（节选）　建设用地以划拨方式供应的，应当建成公办幼儿园或非营利性幼儿园；建设用地以出让方式供应的，应当建成公办幼儿园或者委托办成普惠性民办幼儿园。
两处明示条件及对应事项核对
-/
def check_25a9e8f2d5c8_24 : Rule :=
  ⟨"建设用地以划拨方式供应的", "应当建成公办幼儿园或非营利性幼儿园", "建设用地以出让方式供应的", "应当建成公办幼儿园或者委托办成普惠性民办幼儿园", .independent⟩
theorem rule_25a9e8f2d5c8_24 (e : Evidence) :
    ((review check_25a9e8f2d5c8_24 e).1 = .refer check_25a9e8f2d5c8_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25a9e8f2d5c8_24.first = .yes) ∧
    ((review check_25a9e8f2d5c8_24 e).2 = .refer check_25a9e8f2d5c8_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_25a9e8f2d5c8_24.second = .yes ∧ additional check_25a9e8f2d5c8_24 e = .yes) :=
  review_iff check_25a9e8f2d5c8_24 e
set_option maxRecDepth 4096 in
example : tests check_25a9e8f2d5c8_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

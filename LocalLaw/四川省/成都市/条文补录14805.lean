import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第八条（节选）　侵犯他人专利权，引起纠纷的，由当事人协商解决；不愿协商或者协商不成的，专利权人或者利害关系人可以向人民法院提起民事诉讼，也可以请求市市场监管部门处理。
两处明示条件及对应事项核对
-/
def check_44591fc634ca_8 : Rule :=
  ⟨"侵犯他人专利权，引起纠纷的", "由当事人协商解决", "不愿协商或者协商不成的", "专利权人或者利害关系人可以向人民法院提起民事诉讼，也可以请求市市场监管部门处理", .independent⟩
theorem rule_44591fc634ca_8 (e : Evidence) :
    ((review check_44591fc634ca_8 e).1 = .refer check_44591fc634ca_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_44591fc634ca_8.first = .yes) ∧
    ((review check_44591fc634ca_8 e).2 = .refer check_44591fc634ca_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_44591fc634ca_8.second = .yes ∧ additional check_44591fc634ca_8 e = .yes) :=
  review_iff check_44591fc634ca_8 e
set_option maxRecDepth 4096 in
example : tests check_44591fc634ca_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

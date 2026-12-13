import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第八条（节选）　非本市户籍人口居所为出租房屋的，房屋出租人为居所报送人；存在承包经营、转租或者受委托代管等情形的，承包经营、转租或者受委托代管（含房地产中介服务机构）等实际管理人为居所报送人。
两处明示条件及对应事项核对
-/
def check_3f45855cd70b_8 : Rule :=
  ⟨"非本市户籍人口居所为出租房屋的", "房屋出租人为居所报送人", "存在承包经营、转租或者受委托代管等情形的", "承包经营、转租或者受委托代管（含房地产中介服务机构）等实际管理人为居所报送人", .independent⟩
theorem rule_3f45855cd70b_8 (e : Evidence) :
    ((review check_3f45855cd70b_8 e).1 = .refer check_3f45855cd70b_8.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3f45855cd70b_8.first = .yes) ∧
    ((review check_3f45855cd70b_8 e).2 = .refer check_3f45855cd70b_8.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3f45855cd70b_8.second = .yes ∧ additional check_3f45855cd70b_8 e = .yes) :=
  review_iff check_3f45855cd70b_8 e
set_option maxRecDepth 4096 in
example : tests check_3f45855cd70b_8 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

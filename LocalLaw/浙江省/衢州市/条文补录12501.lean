import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三十八条（节选）　调解员在调解工作中不依法履职的，由其所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位按照有关规定予以罢免或者解聘。
程度条件与前段情形分开核对
-/
def check_f84fb5fab109_38 : Rule :=
  ⟨"调解员在调解工作中不依法履职的", "由其所在的调解组织给予批评教育、责令改正", "情节严重的", "由推选或者聘任单位按照有关规定予以罢免或者解聘", .degree⟩
theorem rule_f84fb5fab109_38 (e : Evidence) :
    ((review check_f84fb5fab109_38 e).1 = .refer check_f84fb5fab109_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f84fb5fab109_38.first = .yes) ∧
    ((review check_f84fb5fab109_38 e).2 = .refer check_f84fb5fab109_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f84fb5fab109_38.second = .yes ∧ additional check_f84fb5fab109_38 e = .yes) :=
  review_iff check_f84fb5fab109_38 e
set_option maxRecDepth 4096 in
example : tests check_f84fb5fab109_38 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement

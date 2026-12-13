import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第二十二条（节选）　调解员在调解工作中不依法履职的，由其所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘。
程度条件与前段情形分开核对
-/
def check_9f4c4a6d8c16_22 : Rule :=
  ⟨"调解员在调解工作中不依法履职的", "由其所在的调解组织给予批评教育、责令改正", "情节严重的", "由推选或者聘任单位予以罢免或者解聘", .degree⟩
theorem rule_9f4c4a6d8c16_22 (e : Evidence) :
    ((review check_9f4c4a6d8c16_22 e).1 = .refer check_9f4c4a6d8c16_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f4c4a6d8c16_22.first = .yes) ∧
    ((review check_9f4c4a6d8c16_22 e).2 = .refer check_9f4c4a6d8c16_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9f4c4a6d8c16_22.second = .yes ∧ additional check_9f4c4a6d8c16_22 e = .yes) :=
  review_iff check_9f4c4a6d8c16_22 e
set_option maxRecDepth 4096 in
example : tests check_9f4c4a6d8c16_22 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement

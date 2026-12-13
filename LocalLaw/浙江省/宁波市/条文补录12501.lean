import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第二十三条（节选）　违反本条例的行为，国家和省有关法律、法规已有规定的，依照其规定处理；造成文物保护点损毁的，依法承担民事责任。
两处明示条件及对应事项核对
-/
def check_d78dbc6c625a_23 : Rule :=
  ⟨"违反本条例的行为，国家和省有关法律、法规已有规定的", "依照其规定处理", "造成文物保护点损毁的", "依法承担民事责任", .independent⟩
theorem rule_d78dbc6c625a_23 (e : Evidence) :
    ((review check_d78dbc6c625a_23 e).1 = .refer check_d78dbc6c625a_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d78dbc6c625a_23.first = .yes) ∧
    ((review check_d78dbc6c625a_23 e).2 = .refer check_d78dbc6c625a_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d78dbc6c625a_23.second = .yes ∧ additional check_d78dbc6c625a_23 e = .yes) :=
  review_iff check_d78dbc6c625a_23 e
set_option maxRecDepth 4096 in
example : tests check_d78dbc6c625a_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第四十一条（节选）　调解员在调解工作中不依法履职的，由其所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位按照有关规定予以罢免或者解聘。
程度条件与前段情形分开核对
-/
def check_0e4e72e7324c_41 : Rule :=
  ⟨"调解员在调解工作中不依法履职的", "由其所在的调解组织给予批评教育、责令改正", "情节严重的", "由推选或者聘任单位按照有关规定予以罢免或者解聘", .degree⟩
theorem rule_0e4e72e7324c_41 (e : Evidence) :
    ((review check_0e4e72e7324c_41 e).1 = .refer check_0e4e72e7324c_41.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0e4e72e7324c_41.first = .yes) ∧
    ((review check_0e4e72e7324c_41 e).2 = .refer check_0e4e72e7324c_41.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_0e4e72e7324c_41.second = .yes ∧ additional check_0e4e72e7324c_41 e = .yes) :=
  review_iff check_0e4e72e7324c_41 e
set_option maxRecDepth 4096 in
example : tests check_0e4e72e7324c_41 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement

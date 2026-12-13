import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第四十八条（节选）　违反本条例规定，发布保健用品虚假广告，欺骗和误导消费者，使购买保健用品或者接受服务的消费者合法权益受到损害的，由广告主承担民事责任；广告经营者、广告发布者明知或者应知广告虚假仍设计、制作、发布的，承担连带责任。
两处明示条件及对应事项核对
-/
def check_96f5d98f296a_48 : Rule :=
  ⟨"违反本条例规定，发布保健用品虚假广告，欺骗和误导消费者，使购买保健用品或者接受服务的消费者合法权益受到损害的", "由广告主承担民事责任", "广告经营者、广告发布者明知或者应知广告虚假仍设计、制作、发布的", "承担连带责任", .independent⟩
theorem rule_96f5d98f296a_48 (e : Evidence) :
    ((review check_96f5d98f296a_48 e).1 = .refer check_96f5d98f296a_48.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_96f5d98f296a_48.first = .yes) ∧
    ((review check_96f5d98f296a_48 e).2 = .refer check_96f5d98f296a_48.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_96f5d98f296a_48.second = .yes ∧ additional check_96f5d98f296a_48 e = .yes) :=
  review_iff check_96f5d98f296a_48 e
set_option maxRecDepth 4096 in
example : tests check_96f5d98f296a_48 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《潍坊市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117
原文节选
第二十三条（节选）　在基本建设工程中发现重要文物需要实施原址保护的，市、县（市、区）人民政府与建设单位协商后，可以另行安排用地或者收回土地使用权、退还已交纳的土地出让金；造成建设单位经济损失的，依法给予补偿。
两处明示条件及对应事项核对
-/
def check_5ff8c5397f83_23 : Rule :=
  ⟨"在基本建设工程中发现重要文物需要实施原址保护的", "市、县（市、区）人民政府与建设单位协商后，可以另行安排用地或者收回土地使用权、退还已交纳的土地出让金", "造成建设单位经济损失的", "依法给予补偿", .independent⟩
theorem rule_5ff8c5397f83_23 (e : Evidence) :
    ((review check_5ff8c5397f83_23 e).1 = .refer check_5ff8c5397f83_23.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5ff8c5397f83_23.first = .yes) ∧
    ((review check_5ff8c5397f83_23 e).2 = .refer check_5ff8c5397f83_23.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5ff8c5397f83_23.second = .yes ∧ additional check_5ff8c5397f83_23 e = .yes) :=
  review_iff check_5ff8c5397f83_23 e
set_option maxRecDepth 4096 in
example : tests check_5ff8c5397f83_23 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

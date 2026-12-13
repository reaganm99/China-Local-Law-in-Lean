import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十六条（节选）　对于被认定为工业遗产的，工业遗产所有权人要依据有关规定，进行保护利用；尚未被认定为工业遗产的，在认定之前，按照国家有关法律、法规规定，市、县（市）区人民政府和建筑物的所有者或者使用者不得随意拆除。
两处明示条件及对应事项核对
-/
def check_217b2e9e0490_16 : Rule :=
  ⟨"对于被认定为工业遗产的", "工业遗产所有权人要依据有关规定，进行保护利用", "尚未被认定为工业遗产的", "在认定之前，按照国家有关法律、法规规定，市、县（市）区人民政府和建筑物的所有者或者使用者不得随意拆除", .independent⟩
theorem rule_217b2e9e0490_16 (e : Evidence) :
    ((review check_217b2e9e0490_16 e).1 = .refer check_217b2e9e0490_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_217b2e9e0490_16.first = .yes) ∧
    ((review check_217b2e9e0490_16 e).2 = .refer check_217b2e9e0490_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_217b2e9e0490_16.second = .yes ∧ additional check_217b2e9e0490_16 e = .yes) :=
  review_iff check_217b2e9e0490_16 e
set_option maxRecDepth 4096 in
example : tests check_217b2e9e0490_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

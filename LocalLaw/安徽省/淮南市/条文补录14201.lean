import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十六条（节选）　见义勇为负伤致残人员符合工伤条件的，享受工伤保险的有关待遇；不符合工伤条件的，由民政部门按照《伤残抚恤管理办法》给予抚恤。
两处明示条件及对应事项核对
-/
def check_9043f43d9c55_16 : Rule :=
  ⟨"见义勇为负伤致残人员符合工伤条件的", "享受工伤保险的有关待遇", "不符合工伤条件的", "由民政部门按照《伤残抚恤管理办法》给予抚恤", .independent⟩
theorem rule_9043f43d9c55_16 (e : Evidence) :
    ((review check_9043f43d9c55_16 e).1 = .refer check_9043f43d9c55_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9043f43d9c55_16.first = .yes) ∧
    ((review check_9043f43d9c55_16 e).2 = .refer check_9043f43d9c55_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9043f43d9c55_16.second = .yes ∧ additional check_9043f43d9c55_16 e = .yes) :=
  review_iff check_9043f43d9c55_16 e
set_option maxRecDepth 4096 in
example : tests check_9043f43d9c55_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十八条（节选）　见义勇为牺牲人员符合革命烈士条件的，由市人民政府向省人民政府报批革命烈士，并按照规定对其家属给予抚恤；不符合革命烈士条件的，由市人民政府给予抚恤。
两处明示条件及对应事项核对
-/
def check_9043f43d9c55_18 : Rule :=
  ⟨"见义勇为牺牲人员符合革命烈士条件的", "由市人民政府向省人民政府报批革命烈士，并按照规定对其家属给予抚恤", "不符合革命烈士条件的", "由市人民政府给予抚恤", .independent⟩
theorem rule_9043f43d9c55_18 (e : Evidence) :
    ((review check_9043f43d9c55_18 e).1 = .refer check_9043f43d9c55_18.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9043f43d9c55_18.first = .yes) ∧
    ((review check_9043f43d9c55_18 e).2 = .refer check_9043f43d9c55_18.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_9043f43d9c55_18.second = .yes ∧ additional check_9043f43d9c55_18 e = .yes) :=
  review_iff check_9043f43d9c55_18 e
set_option maxRecDepth 4096 in
example : tests check_9043f43d9c55_18 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

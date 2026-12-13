import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第五十四条（节选）　法律、行政法规、地方性法规对行政执法主体有规定的，由相关行政执法部门承担行政执法工作；法律、行政法规、地方性法规未作规定的，按照本条例由县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门承担相关行政执法工作。
两处明示条件及对应事项核对
-/
def check_5fbb5c80a713_54 : Rule :=
  ⟨"法律、行政法规、地方性法规对行政执法主体有规定的", "由相关行政执法部门承担行政执法工作", "法律、行政法规、地方性法规未作规定的", "按照本条例由县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门承担相关行政执法工作", .independent⟩
theorem rule_5fbb5c80a713_54 (e : Evidence) :
    ((review check_5fbb5c80a713_54 e).1 = .refer check_5fbb5c80a713_54.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5fbb5c80a713_54.first = .yes) ∧
    ((review check_5fbb5c80a713_54 e).2 = .refer check_5fbb5c80a713_54.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_5fbb5c80a713_54.second = .yes ∧ additional check_5fbb5c80a713_54 e = .yes) :=
  review_iff check_5fbb5c80a713_54 e
set_option maxRecDepth 4096 in
example : tests check_5fbb5c80a713_54 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

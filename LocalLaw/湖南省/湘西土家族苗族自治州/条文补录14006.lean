import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十六条（节选）　核心保护区建筑与历史风貌不协调的，由花垣县人民政府负责改造；建设控制地带原有建筑与保护规划不一致的，由所有权人进行改造，花垣县人民政府依法予以补偿。
两处明示条件及对应事项核对
-/
def check_175780ba3bc3_16 : Rule :=
  ⟨"核心保护区建筑与历史风貌不协调的", "由花垣县人民政府负责改造", "建设控制地带原有建筑与保护规划不一致的", "由所有权人进行改造，花垣县人民政府依法予以补偿", .independent⟩
theorem rule_175780ba3bc3_16 (e : Evidence) :
    ((review check_175780ba3bc3_16 e).1 = .refer check_175780ba3bc3_16.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_175780ba3bc3_16.first = .yes) ∧
    ((review check_175780ba3bc3_16 e).2 = .refer check_175780ba3bc3_16.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_175780ba3bc3_16.second = .yes ∧ additional check_175780ba3bc3_16 e = .yes) :=
  review_iff check_175780ba3bc3_16 e
set_option maxRecDepth 4096 in
example : tests check_175780ba3bc3_16 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

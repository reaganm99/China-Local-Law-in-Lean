import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第四十六条（节选）　属于本条例第四十五条第一款第一项、第二项规定的，只收取一次挖掘城市道路修复费；在禁挖期内抢修的，加收一倍挖掘城市道路修复费。
两处明示条件及对应事项核对
-/
def check_764f5b15458f_46 : Rule :=
  ⟨"属于本条例第四十五条第一款第一项、第二项规定的", "只收取一次挖掘城市道路修复费", "在禁挖期内抢修的", "加收一倍挖掘城市道路修复费", .independent⟩
theorem rule_764f5b15458f_46 (e : Evidence) :
    ((review check_764f5b15458f_46 e).1 = .refer check_764f5b15458f_46.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_764f5b15458f_46.first = .yes) ∧
    ((review check_764f5b15458f_46 e).2 = .refer check_764f5b15458f_46.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_764f5b15458f_46.second = .yes ∧ additional check_764f5b15458f_46 e = .yes) :=
  review_iff check_764f5b15458f_46 e
set_option maxRecDepth 4096 in
example : tests check_764f5b15458f_46 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

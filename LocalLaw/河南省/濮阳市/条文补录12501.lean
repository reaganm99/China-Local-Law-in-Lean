import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第三十五条（节选）　违反本条例第二十二条第一款规定的，由本级人民政府确定的有关执法部门责令停止建设、限期拆除；逾期不拆除的，由本级人民政府责成有关部门依法强制拆除。
后续条件和初始情形分开核对
-/
def check_27540e950a77_35 : Rule :=
  ⟨"违反本条例第二十二条第一款规定的", "由本级人民政府确定的有关执法部门责令停止建设、限期拆除", "逾期不拆除的", "由本级人民政府责成有关部门依法强制拆除", .later⟩
theorem rule_27540e950a77_35 (e : Evidence) :
    ((review check_27540e950a77_35 e).1 = .refer check_27540e950a77_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27540e950a77_35.first = .yes) ∧
    ((review check_27540e950a77_35 e).2 = .refer check_27540e950a77_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_27540e950a77_35.second = .yes ∧ additional check_27540e950a77_35 e = .yes) :=
  review_iff check_27540e950a77_35 e
set_option maxRecDepth 4096 in
example : tests check_27540e950a77_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

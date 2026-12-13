import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《铜仁市电动摩托车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c
原文节选
第二十七条（节选）　法律、法规对燃油助力、混合动力的两轮和三轮摩托车管理有规定的，依照相关规定执行；没有规定的，参照本条例相关规定执行。
两处明示条件及对应事项核对
-/
def check_a1ac5bac45f4_27 : Rule :=
  ⟨"法律、法规对燃油助力、混合动力的两轮和三轮摩托车管理有规定的", "依照相关规定执行", "没有规定的", "参照本条例相关规定执行", .independent⟩
theorem rule_a1ac5bac45f4_27 (e : Evidence) :
    ((review check_a1ac5bac45f4_27 e).1 = .refer check_a1ac5bac45f4_27.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1ac5bac45f4_27.first = .yes) ∧
    ((review check_a1ac5bac45f4_27 e).2 = .refer check_a1ac5bac45f4_27.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_a1ac5bac45f4_27.second = .yes ∧ additional check_a1ac5bac45f4_27 e = .yes) :=
  review_iff check_a1ac5bac45f4_27 e
set_option maxRecDepth 4096 in
example : tests check_a1ac5bac45f4_27 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第四十二条（节选）　违反本条例第二十三条第一款规定的，由县级人民政府自然资源主管部门、乡镇人民政府按照各自职责，责令停止建设，限期拆除；逾期不拆除的，依法强制拆除。
后续条件和初始情形分开核对
-/
def check_93fc3bbf704f_42 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由县级人民政府自然资源主管部门、乡镇人民政府按照各自职责，责令停止建设，限期拆除", "逾期不拆除的", "依法强制拆除", .later⟩
theorem rule_93fc3bbf704f_42 (e : Evidence) :
    ((review check_93fc3bbf704f_42 e).1 = .refer check_93fc3bbf704f_42.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93fc3bbf704f_42.first = .yes) ∧
    ((review check_93fc3bbf704f_42 e).2 = .refer check_93fc3bbf704f_42.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_93fc3bbf704f_42.second = .yes ∧ additional check_93fc3bbf704f_42 e = .yes) :=
  review_iff check_93fc3bbf704f_42 e
set_option maxRecDepth 4096 in
example : tests check_93fc3bbf704f_42 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

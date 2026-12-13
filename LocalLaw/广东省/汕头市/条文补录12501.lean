import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十二条（节选）　各级财政性资金对基础教育学校的投入，涉及政府采购的，实行政府采购统一管理制度；涉及基本建设项目工程的，实行项目审批和招标投标制度。
两处明示条件及对应事项核对
-/
def check_807c81afc841_22 : Rule :=
  ⟨"各级财政性资金对基础教育学校的投入，涉及政府采购的", "实行政府采购统一管理制度", "涉及基本建设项目工程的", "实行项目审批和招标投标制度", .independent⟩
theorem rule_807c81afc841_22 (e : Evidence) :
    ((review check_807c81afc841_22 e).1 = .refer check_807c81afc841_22.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_807c81afc841_22.first = .yes) ∧
    ((review check_807c81afc841_22 e).2 = .refer check_807c81afc841_22.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_807c81afc841_22.second = .yes ∧ additional check_807c81afc841_22 e = .yes) :=
  review_iff check_807c81afc841_22 e
set_option maxRecDepth 4096 in
example : tests check_807c81afc841_22 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第四十条（节选）　违反本条例第二十三条规定，未依法缴纳城市道路占用费或者城市道路挖掘修复费的，责令限期缴纳；逾期不缴纳的，可按日加收千分之二的滞纳金。
后续条件和初始情形分开核对
-/
def check_cd6c3d1270a5_40 : Rule :=
  ⟨"违反本条例第二十三条规定，未依法缴纳城市道路占用费或者城市道路挖掘修复费的", "责令限期缴纳", "逾期不缴纳的", "可按日加收千分之二的滞纳金", .later⟩
theorem rule_cd6c3d1270a5_40 (e : Evidence) :
    ((review check_cd6c3d1270a5_40 e).1 = .refer check_cd6c3d1270a5_40.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cd6c3d1270a5_40.first = .yes) ∧
    ((review check_cd6c3d1270a5_40 e).2 = .refer check_cd6c3d1270a5_40.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_cd6c3d1270a5_40.second = .yes ∧ additional check_cd6c3d1270a5_40 e = .yes) :=
  review_iff check_cd6c3d1270a5_40 e
set_option maxRecDepth 4096 in
example : tests check_cd6c3d1270a5_40 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第五十条（节选）　违反本条例第三十八条规定，在电力设施保护区内兴建建（构）筑物的，由城乡规划行政管理部门责令限期拆除并清理现场；逾期不拆除并清理现场的，依法强制拆除并清理现场，强制拆除和清理现场的费用由违法行为人承担。
后续条件和初始情形分开核对
-/
def check_efe8b96558f0_50 : Rule :=
  ⟨"违反本条例第三十八条规定，在电力设施保护区内兴建建（构）筑物的", "由城乡规划行政管理部门责令限期拆除并清理现场", "逾期不拆除并清理现场的", "依法强制拆除并清理现场，强制拆除和清理现场的费用由违法行为人承担", .later⟩
theorem rule_efe8b96558f0_50 (e : Evidence) :
    ((review check_efe8b96558f0_50 e).1 = .refer check_efe8b96558f0_50.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_efe8b96558f0_50.first = .yes) ∧
    ((review check_efe8b96558f0_50 e).2 = .refer check_efe8b96558f0_50.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_efe8b96558f0_50.second = .yes ∧ additional check_efe8b96558f0_50 e = .yes) :=
  review_iff check_efe8b96558f0_50 e
set_option maxRecDepth 4096 in
example : tests check_efe8b96558f0_50 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

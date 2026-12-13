import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第三十五条（节选）　在两湖流域从事填湖造地、围湖造田、挖塘、开矿、筑坝拦汊以及其他侵占和分割水面行为的，由市以及两湖流域所在地旗县级人民政府自然资源、水行政等主管部门责令停止违法行为，限期拆除违法建筑、清除障碍或者采取其他补救措施，并依法查处；逾期不拆除的，依法强制拆除。
后续条件和初始情形分开核对
-/
def check_2eef9ef52d6b_35 : Rule :=
  ⟨"在两湖流域从事填湖造地、围湖造田、挖塘、开矿、筑坝拦汊以及其他侵占和分割水面行为的", "由市以及两湖流域所在地旗县级人民政府自然资源、水行政等主管部门责令停止违法行为，限期拆除违法建筑、清除障碍或者采取其他补救措施，并依法查处", "逾期不拆除的", "依法强制拆除", .later⟩
theorem rule_2eef9ef52d6b_35 (e : Evidence) :
    ((review check_2eef9ef52d6b_35 e).1 = .refer check_2eef9ef52d6b_35.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2eef9ef52d6b_35.first = .yes) ∧
    ((review check_2eef9ef52d6b_35 e).2 = .refer check_2eef9ef52d6b_35.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2eef9ef52d6b_35.second = .yes ∧ additional check_2eef9ef52d6b_35 e = .yes) :=
  review_iff check_2eef9ef52d6b_35 e
set_option maxRecDepth 4096 in
example : tests check_2eef9ef52d6b_35 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

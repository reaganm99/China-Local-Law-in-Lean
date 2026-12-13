import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第三十一条（节选）　违反第六项规定，遗弃饲养犬只的，由城市管理行政执法部门责令限期改正；拒不改正的，注销养犬登记，三年内不予办理养犬登记。
后续条件和初始情形分开核对
-/
def check_bac08cd5f46c_31 : Rule :=
  ⟨"违反第六项规定，遗弃饲养犬只的", "由城市管理行政执法部门责令限期改正", "拒不改正的", "注销养犬登记，三年内不予办理养犬登记", .later⟩
theorem rule_bac08cd5f46c_31 (e : Evidence) :
    ((review check_bac08cd5f46c_31 e).1 = .refer check_bac08cd5f46c_31.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bac08cd5f46c_31.first = .yes) ∧
    ((review check_bac08cd5f46c_31 e).2 = .refer check_bac08cd5f46c_31.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_bac08cd5f46c_31.second = .yes ∧ additional check_bac08cd5f46c_31 e = .yes) :=
  review_iff check_bac08cd5f46c_31 e
set_option maxRecDepth 4096 in
example : tests check_bac08cd5f46c_31 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《延边朝鲜族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d
原文节选
第五十二条（节选）　社会团体、企事业单位等组织不履行文明行为促进工作职责的，由主管部门责令限期改正；逾期未改正的，予以通报批评。
后续条件和初始情形分开核对
-/
def check_79ab1049284c_52 : Rule :=
  ⟨"社会团体、企事业单位等组织不履行文明行为促进工作职责的", "由主管部门责令限期改正", "逾期未改正的", "予以通报批评", .later⟩
theorem rule_79ab1049284c_52 (e : Evidence) :
    ((review check_79ab1049284c_52 e).1 = .refer check_79ab1049284c_52.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_79ab1049284c_52.first = .yes) ∧
    ((review check_79ab1049284c_52 e).2 = .refer check_79ab1049284c_52.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_79ab1049284c_52.second = .yes ∧ additional check_79ab1049284c_52 e = .yes) :=
  review_iff check_79ab1049284c_52 e
set_option maxRecDepth 4096 in
example : tests check_79ab1049284c_52 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

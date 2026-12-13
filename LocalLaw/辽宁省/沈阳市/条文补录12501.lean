import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十五条（节选）　违反本条例第十五条第七项、第八项规定，志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的，由市或者区、县（市）民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。
后续条件和初始情形分开核对
-/
def check_f4a13763b3db_45 : Rule :=
  ⟨"违反本条例第十五条第七项、第八项规定，志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的", "由市或者区、县（市）民政部门予以警告，责令限期改正", "逾期不改正的", "责令限期停止活动，并可以向社会和有关单位通报", .later⟩
theorem rule_f4a13763b3db_45 (e : Evidence) :
    ((review check_f4a13763b3db_45 e).1 = .refer check_f4a13763b3db_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f4a13763b3db_45.first = .yes) ∧
    ((review check_f4a13763b3db_45 e).2 = .refer check_f4a13763b3db_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_f4a13763b3db_45.second = .yes ∧ additional check_f4a13763b3db_45 e = .yes) :=
  review_iff check_f4a13763b3db_45 e
set_option maxRecDepth 4096 in
example : tests check_f4a13763b3db_45 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

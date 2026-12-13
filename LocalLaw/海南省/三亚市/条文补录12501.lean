import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第四十五条（节选）　市、区爱卫会成员单位违反本办法规定，不履行爱国卫生管理职责和义务的，由同级爱卫会予以通报批评，责令限期改正；逾期不改正的，同级爱卫会可以建议有关部门对主管人员和直接责任人依法给予处分。
后续条件和初始情形分开核对
-/
def check_d457c7ee24ad_45 : Rule :=
  ⟨"市、区爱卫会成员单位违反本办法规定，不履行爱国卫生管理职责和义务的", "由同级爱卫会予以通报批评，责令限期改正", "逾期不改正的", "同级爱卫会可以建议有关部门对主管人员和直接责任人依法给予处分", .later⟩
theorem rule_d457c7ee24ad_45 (e : Evidence) :
    ((review check_d457c7ee24ad_45 e).1 = .refer check_d457c7ee24ad_45.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d457c7ee24ad_45.first = .yes) ∧
    ((review check_d457c7ee24ad_45 e).2 = .refer check_d457c7ee24ad_45.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_d457c7ee24ad_45.second = .yes ∧ additional check_d457c7ee24ad_45 e = .yes) :=
  review_iff check_d457c7ee24ad_45 e
set_option maxRecDepth 4096 in
example : tests check_d457c7ee24ad_45 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

end LocalLaw.Supplement

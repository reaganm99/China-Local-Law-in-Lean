import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《许昌市钧瓷文化保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3
原文节选
第三十三条（节选）　违反本条例规定，在申请进入钧瓷文化资源保护名录过程中弄虚作假的，由市、县（市）、区文化广电和旅游主管部门予以通报批评，取消申请资格；已列入保护名录的，由市人民政府予以撤销，移出保护名录。
两处明示条件及对应事项核对
-/
def check_947351cf4aa2_33 : Rule :=
  ⟨"违反本条例规定，在申请进入钧瓷文化资源保护名录过程中弄虚作假的", "由市、县（市）、区文化广电和旅游主管部门予以通报批评，取消申请资格", "已列入保护名录的", "由市人民政府予以撤销，移出保护名录", .independent⟩
theorem rule_947351cf4aa2_33 (e : Evidence) :
    ((review check_947351cf4aa2_33 e).1 = .refer check_947351cf4aa2_33.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_947351cf4aa2_33.first = .yes) ∧
    ((review check_947351cf4aa2_33 e).2 = .refer check_947351cf4aa2_33.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_947351cf4aa2_33.second = .yes ∧ additional check_947351cf4aa2_33 e = .yes) :=
  review_iff check_947351cf4aa2_33 e
set_option maxRecDepth 4096 in
example : tests check_947351cf4aa2_33 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

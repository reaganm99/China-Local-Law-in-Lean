import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第七十七条（节选）　2005年12月31日前国有土地上已登记房屋因故未办理土地使用权登记的，不动产登记机构可依据房屋权属证书以及土地权属来源证明，确定建设用地使用权范围并在本市主要报纸上予以公告；公告三个月期满无异议的，予以登记。
两处明示条件及对应事项核对
-/
def check_33d26e8efb13_77 : Rule :=
  ⟨"2005年12月31日前国有土地上已登记房屋因故未办理土地使用权登记的", "不动产登记机构可依据房屋权属证书以及土地权属来源证明，确定建设用地使用权范围并在本市主要报纸上予以公告", "公告三个月期满无异议的", "予以登记", .independent⟩
theorem rule_33d26e8efb13_77 (e : Evidence) :
    ((review check_33d26e8efb13_77 e).1 = .refer check_33d26e8efb13_77.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_33d26e8efb13_77.first = .yes) ∧
    ((review check_33d26e8efb13_77 e).2 = .refer check_33d26e8efb13_77.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_33d26e8efb13_77.second = .yes ∧ additional check_33d26e8efb13_77 e = .yes) :=
  review_iff check_33d26e8efb13_77 e
set_option maxRecDepth 4096 in
example : tests check_33d26e8efb13_77 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第二十九条（节选）　擅自使用获得厦门老字号称号的商事主体字号、特有的名称、包装、装潢，构成不正当竞争行为的，依照《中华人民共和国反不正当竞争法》处理；侵犯注册商标专用权的，依照《中华人民共和国商标法》处理。
两处明示条件及对应事项核对
-/
def check_43d34c56fa59_29 : Rule :=
  ⟨"擅自使用获得厦门老字号称号的商事主体字号、特有的名称、包装、装潢，构成不正当竞争行为的", "依照《中华人民共和国反不正当竞争法》处理", "侵犯注册商标专用权的", "依照《中华人民共和国商标法》处理", .independent⟩
theorem rule_43d34c56fa59_29 (e : Evidence) :
    ((review check_43d34c56fa59_29 e).1 = .refer check_43d34c56fa59_29.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_43d34c56fa59_29.first = .yes) ∧
    ((review check_43d34c56fa59_29 e).2 = .refer check_43d34c56fa59_29.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_43d34c56fa59_29.second = .yes ∧ additional check_43d34c56fa59_29 e = .yes) :=
  review_iff check_43d34c56fa59_29 e
set_option maxRecDepth 4096 in
example : tests check_43d34c56fa59_29 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三条（节选）　供热遵循统一规划、分级负责、保障安全、节能环保的原则，
多项原则分项复核
-/
def check_2e87e7ba3a0c_3 : Rule :=
  ⟨"供热", "遵循", "统一规划", "分级负责", ["保障安全", "节能环保"]⟩
theorem rule_2e87e7ba3a0c_3 (e : Evidence) :
    review check_2e87e7ba3a0c_3 e = .met ↔ confirmed check_2e87e7ba3a0c_3 e :=
  met_iff check_2e87e7ba3a0c_3 e
example : tests check_2e87e7ba3a0c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、共治共享、奖惩并举、整体推进的原则，
多项原则分项复核
-/
def check_043e2d3e4340_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "共治共享", ["奖惩并举", "整体推进"]⟩
theorem rule_043e2d3e4340_3 (e : Evidence) :
    review check_043e2d3e4340_3 e = .met ↔ confirmed check_043e2d3e4340_3 e :=
  met_iff check_043e2d3e4340_3 e
example : tests check_043e2d3e4340_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第四条（节选）　水土保持工作坚持统一管理、共同防治和谁造成水土流失谁负责治理的原则。
并列原则分项复核
-/
def check_68580fe61262_4 : Rule :=
  ⟨"水土保持工作", "坚持", "统一管理", "共同防治和谁造成水土流失谁负责治理", []⟩
theorem rule_68580fe61262_4 (e : Evidence) :
    review check_68580fe61262_4 e = .met ↔ confirmed check_68580fe61262_4 e :=
  met_iff check_68580fe61262_4 e
example : tests check_68580fe61262_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第四条（节选）　河道管理实行河长制，坚持全面规划、统筹兼顾、属地管理、生态优先、综合治理、科学利用的原则，
多项原则分项复核
-/
def check_1730cf77969b_4 : Rule :=
  ⟨"河道管理实行河长制，", "坚持", "全面规划", "统筹兼顾", ["属地管理", "生态优先", "综合治理", "科学利用"]⟩
theorem rule_1730cf77969b_4 (e : Evidence) :
    review check_1730cf77969b_4 e = .met ↔ confirmed check_1730cf77969b_4 e :=
  met_iff check_1730cf77969b_4 e
example : tests check_1730cf77969b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

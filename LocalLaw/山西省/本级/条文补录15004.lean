import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三条（节选）　森林公园的建设、保护、利用和管理，坚持统筹规划、分级管理、严格保护、科学利用、协调发展的原则，
多项原则分项复核
-/
def check_11f5a6be7026_3 : Rule :=
  ⟨"森林公园的建设、保护、利用和管理，", "坚持", "统筹规划", "分级管理", ["严格保护", "科学利用", "协调发展"]⟩
theorem rule_11f5a6be7026_3 (e : Evidence) :
    review check_11f5a6be7026_3 e = .met ↔ confirmed check_11f5a6be7026_3 e :=
  met_iff check_11f5a6be7026_3 e
example : tests check_11f5a6be7026_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

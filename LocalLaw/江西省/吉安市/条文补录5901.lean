import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第三条（节选）　工业固体废物污染环境的防治，遵循统筹规划、源头减量、安全分类、资源利用、无害处置、全程监管、污染担责和社会共治的原则。
多项原则分项复核
-/
def check_eae65785ef36_3 : Rule :=
  ⟨"工业固体废物污染环境的防治，", "遵循", "统筹规划", "源头减量", ["安全分类", "资源利用", "无害处置", "全程监管", "污染担责和社会共治"]⟩
theorem rule_eae65785ef36_3 (e : Evidence) :
    review check_eae65785ef36_3 e = .met ↔ confirmed check_eae65785ef36_3 e :=
  met_iff check_eae65785ef36_3 e
example : tests check_eae65785ef36_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

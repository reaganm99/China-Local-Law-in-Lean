import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第四条（节选）　博斯腾湖水生态环境保护工作，坚持预防为主、防治结合、综合治理、损害担责的原则。
多项原则分项复核
-/
def check_a6f8fc744702_4 : Rule :=
  ⟨"博斯腾湖水生态环境保护工作，", "坚持", "预防为主", "防治结合", ["综合治理", "损害担责"]⟩
theorem rule_a6f8fc744702_4 (e : Evidence) :
    review check_a6f8fc744702_4 e = .met ↔ confirmed check_a6f8fc744702_4 e :=
  met_iff check_a6f8fc744702_4 e
example : tests check_a6f8fc744702_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

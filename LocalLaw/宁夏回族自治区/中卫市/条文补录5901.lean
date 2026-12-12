import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第四条（节选）　停车场的规划、建设、使用及监督管理应当遵循政府主导、统筹规划、共治共享原则，
多项原则分项复核
-/
def check_be880f346a46_4 : Rule :=
  ⟨"停车场的规划、建设、使用及监督管理应当", "遵循", "政府主导", "统筹规划", ["共治共享"]⟩
theorem rule_be880f346a46_4 (e : Evidence) :
    review check_be880f346a46_4 e = .met ↔ confirmed check_be880f346a46_4 e :=
  met_iff check_be880f346a46_4 e
example : tests check_be880f346a46_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

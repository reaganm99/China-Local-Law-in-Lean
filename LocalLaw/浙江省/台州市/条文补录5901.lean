import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三条（节选）　城市轨道交通管理应当遵循以人为本、统一规划、安全高效、规范服务的原则。
多项原则分项复核
-/
def check_b709531ec42e_3 : Rule :=
  ⟨"城市轨道交通管理应当", "遵循", "以人为本", "统一规划", ["安全高效", "规范服务"]⟩
theorem rule_b709531ec42e_3 (e : Evidence) :
    review check_b709531ec42e_3 e = .met ↔ confirmed check_b709531ec42e_3 e :=
  met_iff check_b709531ec42e_3 e
example : tests check_b709531ec42e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

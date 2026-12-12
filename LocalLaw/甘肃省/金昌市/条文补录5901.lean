import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《金昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c
原文节选
第三十八条（节选）　城市生活垃圾治理遵循减量化、资源化、无害化原则，
多项原则分项复核
-/
def check_70b5883bd33c_38 : Rule :=
  ⟨"城市生活垃圾治理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_70b5883bd33c_38 (e : Evidence) :
    review check_70b5883bd33c_38 e = .met ↔ confirmed check_70b5883bd33c_38 e :=
  met_iff check_70b5883bd33c_38 e
example : tests check_70b5883bd33c_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

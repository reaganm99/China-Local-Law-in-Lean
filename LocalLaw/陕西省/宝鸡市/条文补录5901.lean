import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第三条（节选）　市容环卫管理工作实行统一领导、分区负责、专业管理、部门联动、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_17caea9dfeb5_3 : Rule :=
  ⟨"市容环卫管理工作", "实行", "统一领导", "分区负责", ["专业管理", "部门联动", "公众参与和社会监督"]⟩
theorem rule_17caea9dfeb5_3 (e : Evidence) :
    review check_17caea9dfeb5_3 e = .met ↔ confirmed check_17caea9dfeb5_3 e :=
  met_iff check_17caea9dfeb5_3 e
example : tests check_17caea9dfeb5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，坚持源头治理、规划先行、统筹兼顾、突出重点的原则，
多项原则分项复核
-/
def check_0af3265117b0_3 : Rule :=
  ⟨"大气污染防治，应当以改善大气环境质量为目标，", "坚持", "源头治理", "规划先行", ["统筹兼顾", "突出重点"]⟩
theorem rule_0af3265117b0_3 (e : Evidence) :
    review check_0af3265117b0_3 e = .met ↔ confirmed check_0af3265117b0_3 e :=
  met_iff check_0af3265117b0_3 e
example : tests check_0af3265117b0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宝鸡市市区餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd65a71c44b66
原文节选
第四条（节选）　餐厨废弃物治理，遵循减量化、无害化、资源化的原则，
多项原则分项复核
-/
def check_61bfda2ad365_4 : Rule :=
  ⟨"餐厨废弃物治理，", "遵循", "减量化", "无害化", ["资源化"]⟩
theorem rule_61bfda2ad365_4 (e : Evidence) :
    review check_61bfda2ad365_4 e = .met ↔ confirmed check_61bfda2ad365_4 e :=
  met_iff check_61bfda2ad365_4 e
example : tests check_61bfda2ad365_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

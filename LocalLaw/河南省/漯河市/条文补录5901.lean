import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《漯河市城市公共汽电车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cc6531b403eb
原文节选
第三条（节选）　城市公共汽电车客运工作应当坚持党的领导，坚持以人民为中心，坚持公益属性，落实优先发展战略，遵循政府主导、统筹规划、安全便捷、绿色环保、服务公众的原则。
多项原则分项复核
-/
def check_897f0c3823e0_3 : Rule :=
  ⟨"城市公共汽电车客运工作应当坚持党的领导，坚持以人民为中心，坚持公益属性，落实优先发展战略，", "遵循", "政府主导", "统筹规划", ["安全便捷", "绿色环保", "服务公众"]⟩
theorem rule_897f0c3823e0_3 (e : Evidence) :
    review check_897f0c3823e0_3 e = .met ↔ confirmed check_897f0c3823e0_3 e :=
  met_iff check_897f0c3823e0_3 e
example : tests check_897f0c3823e0_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第四条（节选）　风景区实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_0db1a9cfba58_4 : Rule :=
  ⟨"风景区", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_0db1a9cfba58_4 (e : Evidence) :
    review check_0db1a9cfba58_4 e = .met ↔ confirmed check_0db1a9cfba58_4 e :=
  met_iff check_0db1a9cfba58_4 e
example : tests check_0db1a9cfba58_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

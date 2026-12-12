import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
原文节选
第四条（节选）　天山天池风景名胜区的保护管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_0ca042374963_4 : Rule :=
  ⟨"天山天池风景名胜区的保护管理工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_0ca042374963_4 (e : Evidence) :
    review check_0ca042374963_4 e = .met ↔ confirmed check_0ca042374963_4 e :=
  met_iff check_0ca042374963_4 e
example : tests check_0ca042374963_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

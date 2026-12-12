import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第十二条（节选）　采用地热等需回灌的热源，应当同时遵循以灌定采、采灌均衡原则，
并列原则分项复核
-/
def check_9c863a61df97_12 : Rule :=
  ⟨"采用地热等需回灌的热源，应当同时", "遵循", "以灌定采", "采灌均衡", []⟩
theorem rule_9c863a61df97_12 (e : Evidence) :
    review check_9c863a61df97_12 e = .met ↔ confirmed check_9c863a61df97_12 e :=
  met_iff check_9c863a61df97_12 e
example : tests check_9c863a61df97_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第三条（节选）　库区的管理、保护和开发利用遵循安全第一、保护优先、统筹兼顾、协同治理、合理利用的原则。
多项原则分项复核
-/
def check_cc3f7da3c0f6_3 : Rule :=
  ⟨"库区的管理、保护和开发利用", "遵循", "安全第一", "保护优先", ["统筹兼顾", "协同治理", "合理利用"]⟩
theorem rule_cc3f7da3c0f6_3 (e : Evidence) :
    review check_cc3f7da3c0f6_3 e = .met ↔ confirmed check_cc3f7da3c0f6_3 e :=
  met_iff check_cc3f7da3c0f6_3 e
example : tests check_cc3f7da3c0f6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第三条（节选）　大运河文化遗产保护坚持统筹管理、统一规划、分级负责、突出保护、强化传承、合理利用的原则，
多项原则分项复核
-/
def check_123e0dc55969_3 : Rule :=
  ⟨"大运河文化遗产保护", "坚持", "统筹管理", "统一规划", ["分级负责", "突出保护", "强化传承", "合理利用"]⟩
theorem rule_123e0dc55969_3 (e : Evidence) :
    review check_123e0dc55969_3 e = .met ↔ confirmed check_123e0dc55969_3 e :=
  met_iff check_123e0dc55969_3 e
example : tests check_123e0dc55969_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第五条（节选）　本市餐厨垃圾管理实行属地管理，遵循谁产生、谁负责和减量化、资源化、无害化原则。
多项原则分项复核
-/
def check_5d81d5b50af1_5 : Rule :=
  ⟨"本市餐厨垃圾管理实行属地管理，", "遵循", "谁产生", "谁负责和减量化", ["资源化", "无害化"]⟩
theorem rule_5d81d5b50af1_5 (e : Evidence) :
    review check_5d81d5b50af1_5 e = .met ↔ confirmed check_5d81d5b50af1_5 e :=
  met_iff check_5d81d5b50af1_5 e
example : tests check_5d81d5b50af1_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

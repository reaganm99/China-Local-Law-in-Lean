import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《商丘市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89
原文节选
第十五条（节选）　市、县（市）、区人大常委会应当遵循择优培育、示范先行、以点带面的原则，
多项原则分项复核
-/
def check_b7bcab7ca50f_15 : Rule :=
  ⟨"市、县（市）、区人大常委会应当", "遵循", "择优培育", "示范先行", ["以点带面"]⟩
theorem rule_b7bcab7ca50f_15 (e : Evidence) :
    review check_b7bcab7ca50f_15 e = .met ↔ confirmed check_b7bcab7ca50f_15 e :=
  met_iff check_b7bcab7ca50f_15 e
example : tests check_b7bcab7ca50f_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第四条（节选）　淮海战役红色资源保护，坚持中国共产党的领导，坚持尊重史实、严格保护、规范管理、永续传承的原则。
多项原则分项复核
-/
def check_797cf8e6ff6f_4 : Rule :=
  ⟨"淮海战役红色资源保护，坚持中国共产党的领导，", "坚持", "尊重史实", "严格保护", ["规范管理", "永续传承"]⟩
theorem rule_797cf8e6ff6f_4 (e : Evidence) :
    review check_797cf8e6ff6f_4 e = .met ↔ confirmed check_797cf8e6ff6f_4 e :=
  met_iff check_797cf8e6ff6f_4 e
example : tests check_797cf8e6ff6f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
原文节选
第三条（节选）　黄河故道生态林保护应当遵循生态优先、保护为主、科学规划、保育结合、可持续发展的原则，
多项原则分项复核
-/
def check_aba14773c211_3 : Rule :=
  ⟨"黄河故道生态林保护应当", "遵循", "生态优先", "保护为主", ["科学规划", "保育结合", "可持续发展"]⟩
theorem rule_aba14773c211_3 (e : Evidence) :
    review check_aba14773c211_3 e = .met ↔ confirmed check_aba14773c211_3 e :=
  met_iff check_aba14773c211_3 e
example : tests check_aba14773c211_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

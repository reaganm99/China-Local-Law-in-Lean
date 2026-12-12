import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第三条（节选）　和美乡村建设应当坚持中国共产党的领导，以政府为主导、农民为主体，遵循因地制宜、规划先行、循序渐进的原则。
多项原则分项复核
-/
def check_93011bd100b7_3 : Rule :=
  ⟨"和美乡村建设应当坚持中国共产党的领导，以政府为主导、农民为主体，", "遵循", "因地制宜", "规划先行", ["循序渐进"]⟩
theorem rule_93011bd100b7_3 (e : Evidence) :
    review check_93011bd100b7_3 e = .met ↔ confirmed check_93011bd100b7_3 e :=
  met_iff check_93011bd100b7_3 e
example : tests check_93011bd100b7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第三条（节选）　地下水管理应当坚持以水定城、以水定地、以水定人、以水定产，遵循统筹规划、保护优先、厉行节约、高效利用、系统治理的原则。
多项原则分项复核
-/
def check_1df3539796b1_3 : Rule :=
  ⟨"地下水管理应当坚持以水定城、以水定地、以水定人、以水定产，", "遵循", "统筹规划", "保护优先", ["厉行节约", "高效利用", "系统治理"]⟩
theorem rule_1df3539796b1_3 (e : Evidence) :
    review check_1df3539796b1_3 e = .met ↔ confirmed check_1df3539796b1_3 e :=
  met_iff check_1df3539796b1_3 e
example : tests check_1df3539796b1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第三条（节选）　城市道路交通管理遵循以人为本、安全第一、依法管理、高效便民的原则，
多项原则分项复核
-/
def check_36941edfa4e5_3 : Rule :=
  ⟨"城市道路交通管理", "遵循", "以人为本", "安全第一", ["依法管理", "高效便民"]⟩
theorem rule_36941edfa4e5_3 (e : Evidence) :
    review check_36941edfa4e5_3 e = .met ↔ confirmed check_36941edfa4e5_3 e :=
  met_iff check_36941edfa4e5_3 e
example : tests check_36941edfa4e5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四条（节选）　社会信用体系建设坚持法治引领、政府主导、社会共建、奖惩结合、强化应用的原则。
多项原则分项复核
-/
def check_409d5a319aa2_4 : Rule :=
  ⟨"社会信用体系建设", "坚持", "法治引领", "政府主导", ["社会共建", "奖惩结合", "强化应用"]⟩
theorem rule_409d5a319aa2_4 (e : Evidence) :
    review check_409d5a319aa2_4 e = .met ↔ confirmed check_409d5a319aa2_4 e :=
  met_iff check_409d5a319aa2_4 e
example : tests check_409d5a319aa2_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

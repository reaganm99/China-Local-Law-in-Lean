import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第三条（节选）　促进民宿发展，应当坚持中国共产党的领导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，遵循生态优先、文化为根、以人为本、融合发展、规范有序的原则，
多项原则分项复核
-/
def check_1a0c1522651b_3 : Rule :=
  ⟨"促进民宿发展，应当坚持中国共产党的领导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，", "遵循", "生态优先", "文化为根", ["以人为本", "融合发展", "规范有序"]⟩
theorem rule_1a0c1522651b_3 (e : Evidence) :
    review check_1a0c1522651b_3 e = .met ↔ confirmed check_1a0c1522651b_3 e :=
  met_iff check_1a0c1522651b_3 e
example : tests check_1a0c1522651b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

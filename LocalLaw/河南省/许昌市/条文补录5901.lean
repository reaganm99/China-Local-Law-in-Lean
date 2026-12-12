import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三条（节选）　城乡规划工作坚持中国共产党的领导，遵循生态优先、城乡融合、集约高效、赓续文脉的原则，
多项原则分项复核
-/
def check_751fefcb07a5_3 : Rule :=
  ⟨"城乡规划工作坚持中国共产党的领导，", "遵循", "生态优先", "城乡融合", ["集约高效", "赓续文脉"]⟩
theorem rule_751fefcb07a5_3 (e : Evidence) :
    review check_751fefcb07a5_3 e = .met ↔ confirmed check_751fefcb07a5_3 e :=
  met_iff check_751fefcb07a5_3 e
example : tests check_751fefcb07a5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第四条（节选）　文明行为促进工作应当坚持以人为本、统筹推进、奖惩并举、重在养成的原则，
多项原则分项复核
-/
def check_f5baf8e9b95c_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "统筹推进", ["奖惩并举", "重在养成"]⟩
theorem rule_f5baf8e9b95c_4 (e : Evidence) :
    review check_f5baf8e9b95c_4 e = .met ↔ confirmed check_f5baf8e9b95c_4 e :=
  met_iff check_f5baf8e9b95c_4 e
example : tests check_f5baf8e9b95c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

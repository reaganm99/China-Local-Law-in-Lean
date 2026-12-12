import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四条（节选）　村庄规划坚持以人为本、生态保护、因地制宜、节约资源的原则，
多项原则分项复核
-/
def check_d03d68c0bed9_4 : Rule :=
  ⟨"村庄规划", "坚持", "以人为本", "生态保护", ["因地制宜", "节约资源"]⟩
theorem rule_d03d68c0bed9_4 (e : Evidence) :
    review check_d03d68c0bed9_4 e = .met ↔ confirmed check_d03d68c0bed9_4 e :=
  met_iff check_d03d68c0bed9_4 e
example : tests check_d03d68c0bed9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

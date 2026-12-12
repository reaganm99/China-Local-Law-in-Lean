import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第三条（节选）　自然保护区的保护、建设、管理和利用应当尊重自然、顺应自然、保护自然，坚持全面规划、保护优先、科学管理、合理利用、持续发展的原则，
多项原则分项复核
-/
def check_b63c04058019_3 : Rule :=
  ⟨"自然保护区的保护、建设、管理和利用应当尊重自然、顺应自然、保护自然，", "坚持", "全面规划", "保护优先", ["科学管理", "合理利用", "持续发展"]⟩
theorem rule_b63c04058019_3 (e : Evidence) :
    review check_b63c04058019_3 e = .met ↔ confirmed check_b63c04058019_3 e :=
  met_iff check_b63c04058019_3 e
example : tests check_b63c04058019_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

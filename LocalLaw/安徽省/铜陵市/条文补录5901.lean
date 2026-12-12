import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第三条（节选）　非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，坚持党委领导、政府负责、部门协同、社会参与的工作原则。
多项原则分项复核
-/
def check_474061609a1e_3 : Rule :=
  ⟨"非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的工作方针，", "坚持", "党委领导", "政府负责", ["部门协同", "社会参与的工作"]⟩
theorem rule_474061609a1e_3 (e : Evidence) :
    review check_474061609a1e_3 e = .met ↔ confirmed check_474061609a1e_3 e :=
  met_iff check_474061609a1e_3 e
example : tests check_474061609a1e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

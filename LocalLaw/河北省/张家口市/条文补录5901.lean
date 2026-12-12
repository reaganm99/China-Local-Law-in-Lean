import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第二十三条（节选）　大型群众性活动的安全管理应当遵循安全第一、预防为主的方针，坚持承办者负责、政府监管的原则。
并列原则分项复核
-/
def check_6bddf5aebdfd_23 : Rule :=
  ⟨"大型群众性活动的安全管理应当遵循安全第一、预防为主的方针，", "坚持", "承办者负责", "政府监管", []⟩
theorem rule_6bddf5aebdfd_23 (e : Evidence) :
    review check_6bddf5aebdfd_23 e = .met ↔ confirmed check_6bddf5aebdfd_23 e :=
  met_iff check_6bddf5aebdfd_23 e
example : tests check_6bddf5aebdfd_23 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
原文节选
第三条（节选）　气候资源的保护和开发利用应当遵循自然生态规律，坚持生态优先、统筹规划、趋利避害、依法开发、科学利用的原则。
多项原则分项复核
-/
def check_cdee6ecf3ff7_3 : Rule :=
  ⟨"气候资源的保护和开发利用应当遵循自然生态规律，", "坚持", "生态优先", "统筹规划", ["趋利避害", "依法开发", "科学利用"]⟩
theorem rule_cdee6ecf3ff7_3 (e : Evidence) :
    review check_cdee6ecf3ff7_3 e = .met ↔ confirmed check_cdee6ecf3ff7_3 e :=
  met_iff check_cdee6ecf3ff7_3 e
example : tests check_cdee6ecf3ff7_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

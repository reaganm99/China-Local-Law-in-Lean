import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三条（节选）　农村人居环境治理坚持因地制宜、规划先行、立足农村、问需于民、持续推进的原则。
多项原则分项复核
-/
def check_1b4b68a579c9_3 : Rule :=
  ⟨"农村人居环境治理", "坚持", "因地制宜", "规划先行", ["立足农村", "问需于民", "持续推进"]⟩
theorem rule_1b4b68a579c9_3 (e : Evidence) :
    review check_1b4b68a579c9_3 e = .met ↔ confirmed check_1b4b68a579c9_3 e :=
  met_iff check_1b4b68a579c9_3 e
example : tests check_1b4b68a579c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第三条（节选）　城市管理行政执法应当遵循以人为本、依法治理、源头治理、权责一致、协调创新的原则，
多项原则分项复核
-/
def check_081176c8c6fd_3 : Rule :=
  ⟨"城市管理行政执法应当", "遵循", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_081176c8c6fd_3 (e : Evidence) :
    review check_081176c8c6fd_3 e = .met ↔ confirmed check_081176c8c6fd_3 e :=
  met_iff check_081176c8c6fd_3 e
example : tests check_081176c8c6fd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第四条（节选）　生态文明建设应当坚持节约优先、保护优先、预防为主、综合治理、损害担责的原则，
多项原则分项复核
-/
def check_5aec7c0eed10_4 : Rule :=
  ⟨"生态文明建设应当", "坚持", "节约优先", "保护优先", ["预防为主", "综合治理", "损害担责"]⟩
theorem rule_5aec7c0eed10_4 (e : Evidence) :
    review check_5aec7c0eed10_4 e = .met ↔ confirmed check_5aec7c0eed10_4 e :=
  met_iff check_5aec7c0eed10_4 e
example : tests check_5aec7c0eed10_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

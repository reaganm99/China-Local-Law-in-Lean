import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第九条（节选）　全民健身活动应当体现全面性、多样性、个性化，坚持老少皆宜、全民参与以及自愿、因地制宜、注重实效、科学文明、保障安全的原则。
多项原则分项复核
-/
def check_4e84499d2e10_9 : Rule :=
  ⟨"全民健身活动应当体现全面性、多样性、个性化，", "坚持", "老少皆宜", "全民参与以及自愿", ["因地制宜", "注重实效", "科学文明", "保障安全"]⟩
theorem rule_4e84499d2e10_9 (e : Evidence) :
    review check_4e84499d2e10_9 e = .met ↔ confirmed check_4e84499d2e10_9 e :=
  met_iff check_4e84499d2e10_9 e
example : tests check_4e84499d2e10_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第四条（节选）　智慧城市建设应当遵循以人为本、服务为主、统筹规划、资源共享、因地制宜、可管可控、确保安全的原则。
多项原则分项复核
-/
def check_92b08fe211a7_4 : Rule :=
  ⟨"智慧城市建设应当", "遵循", "以人为本", "服务为主", ["统筹规划", "资源共享", "因地制宜", "可管可控", "确保安全"]⟩
theorem rule_92b08fe211a7_4 (e : Evidence) :
    review check_92b08fe211a7_4 e = .met ↔ confirmed check_92b08fe211a7_4 e :=
  met_iff check_92b08fe211a7_4 e
example : tests check_92b08fe211a7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第三条（节选）　开发、利用、节约、保护水资源应当坚持以水定城、以水定地、以水定人、以水定产的原则，
多项原则分项复核
-/
def check_7a952116babf_3 : Rule :=
  ⟨"开发、利用、节约、保护水资源应当", "坚持", "以水定城", "以水定地", ["以水定人", "以水定产"]⟩
theorem rule_7a952116babf_3 (e : Evidence) :
    review check_7a952116babf_3 e = .met ↔ confirmed check_7a952116babf_3 e :=
  met_iff check_7a952116babf_3 e
example : tests check_7a952116babf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

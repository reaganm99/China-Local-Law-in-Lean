import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三条（节选）　农村村民住房建设管理遵循规划先行、先批后建、一户一宅、适度集中的原则，
多项原则分项复核
-/
def check_ae117bee136b_3 : Rule :=
  ⟨"农村村民住房建设管理", "遵循", "规划先行", "先批后建", ["一户一宅", "适度集中"]⟩
theorem rule_ae117bee136b_3 (e : Evidence) :
    review check_ae117bee136b_3 e = .met ↔ confirmed check_ae117bee136b_3 e :=
  met_iff check_ae117bee136b_3 e
example : tests check_ae117bee136b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第四条（节选）　城市管理应当坚持以人为本、依法治理、源头治理、权责一致、协调创新的原则。
多项原则分项复核
-/
def check_9ddf1a8e5ec8_4 : Rule :=
  ⟨"城市管理应当", "坚持", "以人为本", "依法治理", ["源头治理", "权责一致", "协调创新"]⟩
theorem rule_9ddf1a8e5ec8_4 (e : Evidence) :
    review check_9ddf1a8e5ec8_4 e = .met ↔ confirmed check_9ddf1a8e5ec8_4 e :=
  met_iff check_9ddf1a8e5ec8_4 e
example : tests check_9ddf1a8e5ec8_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第三条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制，坚持以人为本、共建共享、突出重点、统筹推进、奖惩结合的原则。
多项原则分项复核
-/
def check_13d2d2e04aa2_3 : Rule :=
  ⟨"文明行为促进工作应当构建党委统一领导、政府组织实施、部门各负其责、社会共同参与的工作机制，", "坚持", "以人为本", "共建共享", ["突出重点", "统筹推进", "奖惩结合"]⟩
theorem rule_13d2d2e04aa2_3 (e : Evidence) :
    review check_13d2d2e04aa2_3 e = .met ↔ confirmed check_13d2d2e04aa2_3 e :=
  met_iff check_13d2d2e04aa2_3 e
example : tests check_13d2d2e04aa2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

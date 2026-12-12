import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第三条（节选）　文明祭祀活动坚持文明节俭、绿色生态、移风易俗的原则，
多项原则分项复核
-/
def check_9d5192c0df9d_3 : Rule :=
  ⟨"文明祭祀活动", "坚持", "文明节俭", "绿色生态", ["移风易俗"]⟩
theorem rule_9d5192c0df9d_3 (e : Evidence) :
    review check_9d5192c0df9d_3 e = .met ↔ confirmed check_9d5192c0df9d_3 e :=
  met_iff check_9d5192c0df9d_3 e
example : tests check_9d5192c0df9d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第三条（节选）　煤矸石污染环境防治坚持减量化、资源化、无害化和损害担责的原则，
多项原则分项复核
-/
def check_4ebd1e790f6a_3 : Rule :=
  ⟨"煤矸石污染环境防治", "坚持", "减量化", "资源化", ["无害化和损害担责"]⟩
theorem rule_4ebd1e790f6a_3 (e : Evidence) :
    review check_4ebd1e790f6a_3 e = .met ↔ confirmed check_4ebd1e790f6a_3 e :=
  met_iff check_4ebd1e790f6a_3 e
example : tests check_4ebd1e790f6a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

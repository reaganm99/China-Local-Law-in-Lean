import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第四条（节选）　建筑垃圾管理坚持减量化、资源化、无害化和污染担责的原则，
多项原则分项复核
-/
def check_0404b09ee550_4 : Rule :=
  ⟨"建筑垃圾管理", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_0404b09ee550_4 (e : Evidence) :
    review check_0404b09ee550_4 e = .met ↔ confirmed check_0404b09ee550_4 e :=
  met_iff check_0404b09ee550_4 e
example : tests check_0404b09ee550_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

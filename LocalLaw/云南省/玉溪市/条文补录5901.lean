import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第三条（节选）　泉域水资源保护坚持统筹规划、保护优先、系统治理、可持续利用的原则。
多项原则分项复核
-/
def check_aa6ea792ce09_3 : Rule :=
  ⟨"泉域水资源保护", "坚持", "统筹规划", "保护优先", ["系统治理", "可持续利用"]⟩
theorem rule_aa6ea792ce09_3 (e : Evidence) :
    review check_aa6ea792ce09_3 e = .met ↔ confirmed check_aa6ea792ce09_3 e :=
  met_iff check_aa6ea792ce09_3 e
example : tests check_aa6ea792ce09_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第三条（节选）　名城的保护遵循科学规划、严格保护、传承发展、合理利用的原则，
多项原则分项复核
-/
def check_6b0a80e7f27c_3 : Rule :=
  ⟨"名城的保护", "遵循", "科学规划", "严格保护", ["传承发展", "合理利用"]⟩
theorem rule_6b0a80e7f27c_3 (e : Evidence) :
    review check_6b0a80e7f27c_3 e = .met ↔ confirmed check_6b0a80e7f27c_3 e :=
  met_iff check_6b0a80e7f27c_3 e
example : tests check_6b0a80e7f27c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

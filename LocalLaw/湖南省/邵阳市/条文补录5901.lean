import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第三条（节选）　文明行为促进应当坚持党委领导、政府主导、社会协同的工作原则，
多项原则分项复核
-/
def check_e495f8387536_3 : Rule :=
  ⟨"文明行为促进应当", "坚持", "党委领导", "政府主导", ["社会协同的工作"]⟩
theorem rule_e495f8387536_3 (e : Evidence) :
    review check_e495f8387536_3 e = .met ↔ confirmed check_e495f8387536_3 e :=
  met_iff check_e495f8387536_3 e
example : tests check_e495f8387536_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十八条（节选）　资江流域水资源保护与利用，应当符合水功能区划、生态流量管控指标的要求，遵循节水优先、以水定需、量水而行的原则，
多项原则分项复核
-/
def check_35b2af2797c6_18 : Rule :=
  ⟨"资江流域水资源保护与利用，应当符合水功能区划、生态流量管控指标的要求，", "遵循", "节水优先", "以水定需", ["量水而行"]⟩
theorem rule_35b2af2797c6_18 (e : Evidence) :
    review check_35b2af2797c6_18 e = .met ↔ confirmed check_35b2af2797c6_18 e :=
  met_iff check_35b2af2797c6_18 e
example : tests check_35b2af2797c6_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

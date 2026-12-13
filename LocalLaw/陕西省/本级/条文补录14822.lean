import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第四条（节选）　本省献血工作遵循政府推动、公民自愿、统一管理、确保安全的原则。
多项原则分项复核
-/
def check_ab29e1352fde_4 : Rule :=
  ⟨"本省献血工作", "遵循", "政府推动", "公民自愿", ["统一管理", "确保安全"]⟩
theorem rule_ab29e1352fde_4 (e : Evidence) :
    review check_ab29e1352fde_4 e = .met ↔ confirmed check_ab29e1352fde_4 e :=
  met_iff check_ab29e1352fde_4 e
example : tests check_ab29e1352fde_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

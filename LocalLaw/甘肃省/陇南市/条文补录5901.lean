import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《陇南市哈达铺红军长征旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a
原文节选
第四条（节选）　哈达铺红军长征旧址保护应当坚持党的全面领导，遵循有效保护、科学管理、合理利用、永续传承的原则，
多项原则分项复核
-/
def check_df932d460ccb_4 : Rule :=
  ⟨"哈达铺红军长征旧址保护应当坚持党的全面领导，", "遵循", "有效保护", "科学管理", ["合理利用", "永续传承"]⟩
theorem rule_df932d460ccb_4 (e : Evidence) :
    review check_df932d460ccb_4 e = .met ↔ confirmed check_df932d460ccb_4 e :=
  met_iff check_df932d460ccb_4 e
example : tests check_df932d460ccb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

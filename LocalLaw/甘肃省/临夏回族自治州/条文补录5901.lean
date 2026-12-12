import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十五条（节选）　业主、物业使用人应当按照有利生产、方便生活、团结互助、公平合理的原则，
多项原则分项复核
-/
def check_964f80f2700f_45 : Rule :=
  ⟨"业主、物业使用人应当", "按照", "有利生产", "方便生活", ["团结互助", "公平合理"]⟩
theorem rule_964f80f2700f_45 (e : Evidence) :
    review check_964f80f2700f_45 e = .met ↔ confirmed check_964f80f2700f_45 e :=
  met_iff check_964f80f2700f_45 e
example : tests check_964f80f2700f_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

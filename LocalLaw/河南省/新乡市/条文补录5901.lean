import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第三条（节选）　传统村落保护应当坚持政府引导、村民主体、社会参与，遵循规划先行、保护优先、兼顾发展、活态传承、合理利用的原则。
多项原则分项复核
-/
def check_1cb0576e86c9_3 : Rule :=
  ⟨"传统村落保护应当坚持政府引导、村民主体、社会参与，", "遵循", "规划先行", "保护优先", ["兼顾发展", "活态传承", "合理利用"]⟩
theorem rule_1cb0576e86c9_3 (e : Evidence) :
    review check_1cb0576e86c9_3 e = .met ↔ confirmed check_1cb0576e86c9_3 e :=
  met_iff check_1cb0576e86c9_3 e
example : tests check_1cb0576e86c9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三条（节选）　城市市容和环境卫生管理工作坚持统一领导、分级负责、部门协作、公众参与和社会监督的原则。
多项原则分项复核
-/
def check_c7acdcf67786_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作", "坚持", "统一领导", "分级负责", ["部门协作", "公众参与和社会监督"]⟩
theorem rule_c7acdcf67786_3 (e : Evidence) :
    review check_c7acdcf67786_3 e = .met ↔ confirmed check_c7acdcf67786_3 e :=
  met_iff check_c7acdcf67786_3 e
example : tests check_c7acdcf67786_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

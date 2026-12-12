import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三条（节选）　开发区的建设和发展，坚持统筹规划、内引外联、创新驱动、绿色发展的原则。
多项原则分项复核
-/
def check_8dbf4e1cf7ea_3 : Rule :=
  ⟨"开发区的建设和发展，", "坚持", "统筹规划", "内引外联", ["创新驱动", "绿色发展"]⟩
theorem rule_8dbf4e1cf7ea_3 (e : Evidence) :
    review check_8dbf4e1cf7ea_3 e = .met ↔ confirmed check_8dbf4e1cf7ea_3 e :=
  met_iff check_8dbf4e1cf7ea_3 e
example : tests check_8dbf4e1cf7ea_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

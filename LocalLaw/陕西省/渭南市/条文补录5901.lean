import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持源头治理、规划先行、防治结合的原则，
多项原则分项复核
-/
def check_baec4ad0fda2_3 : Rule :=
  ⟨"大气污染防治应当以改善大气环境质量为目标，", "坚持", "源头治理", "规划先行", ["防治结合"]⟩
theorem rule_baec4ad0fda2_3 (e : Evidence) :
    review check_baec4ad0fda2_3 e = .met ↔ confirmed check_baec4ad0fda2_3 e :=
  met_iff check_baec4ad0fda2_3 e
example : tests check_baec4ad0fda2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第十条（节选）　市、县（市、区）人民政府按照属地管理、分级负责的原则，
并列原则分项复核
-/
def check_baec4ad0fda2_10 : Rule :=
  ⟨"市、县（市、区）人民政府", "按照", "属地管理", "分级负责", []⟩
theorem rule_baec4ad0fda2_10 (e : Evidence) :
    review check_baec4ad0fda2_10 e = .met ↔ confirmed check_baec4ad0fda2_10 e :=
  met_iff check_baec4ad0fda2_10 e
example : tests check_baec4ad0fda2_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

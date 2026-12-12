import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_41a42e14d482_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_41a42e14d482_3 (e : Evidence) :
    review check_41a42e14d482_3 e = .met ↔ confirmed check_41a42e14d482_3 e :=
  met_iff check_41a42e14d482_3 e
example : tests check_41a42e14d482_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第四十五条（节选）　市、区（市）人民政府及其有关部门应当按照鼓励创新和发展、确保质量和安全的原则，
并列原则分项复核
-/
def check_41a42e14d482_45 : Rule :=
  ⟨"市、区（市）人民政府及其有关部门应当", "按照", "鼓励创新和发展", "确保质量和安全", []⟩
theorem rule_41a42e14d482_45 (e : Evidence) :
    review check_41a42e14d482_45 e = .met ↔ confirmed check_41a42e14d482_45 e :=
  met_iff check_41a42e14d482_45 e
example : tests check_41a42e14d482_45 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第四条（节选）　停车管理坚持政府主导、社会共治、科学规划、规范管理、高效便民的原则，
多项原则分项复核
-/
def check_69a74300a38c_4 : Rule :=
  ⟨"停车管理", "坚持", "政府主导", "社会共治", ["科学规划", "规范管理", "高效便民"]⟩
theorem rule_69a74300a38c_4 (e : Evidence) :
    review check_69a74300a38c_4 e = .met ↔ confirmed check_69a74300a38c_4 e :=
  met_iff check_69a74300a38c_4 e
example : tests check_69a74300a38c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第十五条（节选）　管道燃气特许经营实施机构应当按照公开、公平、公正的原则，
多项原则分项复核
-/
def check_82a418a2be96_15 : Rule :=
  ⟨"管道燃气特许经营实施机构应当", "按照", "公开", "公平", ["公正"]⟩
theorem rule_82a418a2be96_15 (e : Evidence) :
    review check_82a418a2be96_15 e = .met ↔ confirmed check_82a418a2be96_15 e :=
  met_iff check_82a418a2be96_15 e
example : tests check_82a418a2be96_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第三条（节选）　锂电产业发展遵循政策引导、创新驱动、产业协同、集聚发展的原则。
多项原则分项复核
-/
def check_b0b9e1d36b95_3 : Rule :=
  ⟨"锂电产业发展", "遵循", "政策引导", "创新驱动", ["产业协同", "集聚发展"]⟩
theorem rule_b0b9e1d36b95_3 (e : Evidence) :
    review check_b0b9e1d36b95_3 e = .met ↔ confirmed check_b0b9e1d36b95_3 e :=
  met_iff check_b0b9e1d36b95_3 e
example : tests check_b0b9e1d36b95_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

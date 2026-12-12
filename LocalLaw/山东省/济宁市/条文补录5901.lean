import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第三条（节选）　大运河岸线保护管理遵循生态优先、绿色发展、科学规划、有序开发、分区保护、集约利用的原则，
多项原则分项复核
-/
def check_461c8651c8b6_3 : Rule :=
  ⟨"大运河岸线保护管理", "遵循", "生态优先", "绿色发展", ["科学规划", "有序开发", "分区保护", "集约利用"]⟩
theorem rule_461c8651c8b6_3 (e : Evidence) :
    review check_461c8651c8b6_3 e = .met ↔ confirmed check_461c8651c8b6_3 e :=
  met_iff check_461c8651c8b6_3 e
example : tests check_461c8651c8b6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第三条（节选）　大运河文化遗产保护、传承和利用工作遵循保护优先、科学规划、活化传承、合理利用的原则，
多项原则分项复核
-/
def check_1f90e138c4ab_3 : Rule :=
  ⟨"大运河文化遗产保护、传承和利用工作", "遵循", "保护优先", "科学规划", ["活化传承", "合理利用"]⟩
theorem rule_1f90e138c4ab_3 (e : Evidence) :
    review check_1f90e138c4ab_3 e = .met ↔ confirmed check_1f90e138c4ab_3 e :=
  met_iff check_1f90e138c4ab_3 e
example : tests check_1f90e138c4ab_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三条（节选）　文明行为促进工作实行法治与德治相结合，坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_cc49fe915bac_3 : Rule :=
  ⟨"文明行为促进工作实行法治与德治相结合，", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_cc49fe915bac_3 (e : Evidence) :
    review check_cc49fe915bac_3 e = .met ↔ confirmed check_cc49fe915bac_3 e :=
  met_iff check_cc49fe915bac_3 e
example : tests check_cc49fe915bac_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

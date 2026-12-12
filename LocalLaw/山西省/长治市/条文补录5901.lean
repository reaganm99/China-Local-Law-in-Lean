import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三条（节选）　大气污染防治，应当以改善大气环境质量为目标，遵循以人为本、预防为主、源头治理、规划先行、综合施策、损害担责的原则。
多项原则分项复核
-/
def check_7d1c0d672e3e_3 : Rule :=
  ⟨"大气污染防治，应当以改善大气环境质量为目标，", "遵循", "以人为本", "预防为主", ["源头治理", "规划先行", "综合施策", "损害担责"]⟩
theorem rule_7d1c0d672e3e_3 (e : Evidence) :
    review check_7d1c0d672e3e_3 e = .met ↔ confirmed check_7d1c0d672e3e_3 e :=
  met_iff check_7d1c0d672e3e_3 e
example : tests check_7d1c0d672e3e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四条（节选）　文明行为促进工作坚持以人为本、政府主导、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_44829883b391_4 : Rule :=
  ⟨"文明行为促进工作", "坚持", "以人为本", "政府主导", ["社会共治", "奖惩结合", "系统推进"]⟩
theorem rule_44829883b391_4 (e : Evidence) :
    review check_44829883b391_4 e = .met ↔ confirmed check_44829883b391_4 e :=
  met_iff check_44829883b391_4 e
example : tests check_44829883b391_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

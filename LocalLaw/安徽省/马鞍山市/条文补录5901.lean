import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三条（节选）　优化营商环境工作应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_1135e221887c_3 : Rule :=
  ⟨"优化营商环境工作应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_1135e221887c_3 (e : Evidence) :
    review check_1135e221887c_3 e = .met ↔ confirmed check_1135e221887c_3 e :=
  met_iff check_1135e221887c_3 e
example : tests check_1135e221887c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第三十六条（节选）　市、县（区）人民政府及有关部门应当按照鼓励创新和发展、确保质量和安全的原则，
并列原则分项复核
-/
def check_1135e221887c_36 : Rule :=
  ⟨"市、县（区）人民政府及有关部门应当", "按照", "鼓励创新和发展", "确保质量和安全", []⟩
theorem rule_1135e221887c_36 (e : Evidence) :
    review check_1135e221887c_36 e = .met ↔ confirmed check_1135e221887c_36 e :=
  met_iff check_1135e221887c_36 e
example : tests check_1135e221887c_36 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府推进、社会共治原则，
多项原则分项复核
-/
def check_7a374cbff06e_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "党委领导", "政府推进", ["社会共治"]⟩
theorem rule_7a374cbff06e_3 (e : Evidence) :
    review check_7a374cbff06e_3 e = .met ↔ confirmed check_7a374cbff06e_3 e :=
  met_iff check_7a374cbff06e_3 e
example : tests check_7a374cbff06e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

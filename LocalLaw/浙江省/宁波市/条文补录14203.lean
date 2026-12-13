import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第三条（节选）　出租房安全管理遵循安全第一、源头预防、强化监管、综合治理的原则，
多项原则分项复核
-/
def check_51ede8742c23_3 : Rule :=
  ⟨"出租房安全管理", "遵循", "安全第一", "源头预防", ["强化监管", "综合治理"]⟩
theorem rule_51ede8742c23_3 (e : Evidence) :
    review check_51ede8742c23_3 e = .met ↔ confirmed check_51ede8742c23_3 e :=
  met_iff check_51ede8742c23_3 e
example : tests check_51ede8742c23_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第三条（节选）　气象灾害防御遵循以人为本、统筹规划、分工合作、预防为主、科学防御的原则。
多项原则分项复核
-/
def check_8699ace607c4_3 : Rule :=
  ⟨"气象灾害防御", "遵循", "以人为本", "统筹规划", ["分工合作", "预防为主", "科学防御"]⟩
theorem rule_8699ace607c4_3 (e : Evidence) :
    review check_8699ace607c4_3 e = .met ↔ confirmed check_8699ace607c4_3 e :=
  met_iff check_8699ace607c4_3 e
example : tests check_8699ace607c4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三条（节选）　职业技能培训以提高技能、服务就业、促进经济社会高质量发展为目标，坚持需求导向、普惠共享、技能为本、统筹推进的原则，
多项原则分项复核
-/
def check_f6abd23a9fe9_3 : Rule :=
  ⟨"职业技能培训以提高技能、服务就业、促进经济社会高质量发展为目标，", "坚持", "需求导向", "普惠共享", ["技能为本", "统筹推进"]⟩
theorem rule_f6abd23a9fe9_3 (e : Evidence) :
    review check_f6abd23a9fe9_3 e = .met ↔ confirmed check_f6abd23a9fe9_3 e :=
  met_iff check_f6abd23a9fe9_3 e
example : tests check_f6abd23a9fe9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

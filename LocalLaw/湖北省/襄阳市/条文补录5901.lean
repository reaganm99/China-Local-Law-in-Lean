import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第四条（节选）　襄阳古城保护管理遵循保护优先、科学规划、严格管理、合理利用的原则。
多项原则分项复核
-/
def check_afa446c5bbe6_4 : Rule :=
  ⟨"襄阳古城保护管理", "遵循", "保护优先", "科学规划", ["严格管理", "合理利用"]⟩
theorem rule_afa446c5bbe6_4 (e : Evidence) :
    review check_afa446c5bbe6_4 e = .met ↔ confirmed check_afa446c5bbe6_4 e :=
  met_iff check_afa446c5bbe6_4 e
example : tests check_afa446c5bbe6_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第三条（节选）　建筑垃圾治理应当坚持政府主导、市场运作、全程监管、属地管理，实行减量化、资源化、无害化和谁产生谁承担处置责任的原则。
多项原则分项复核
-/
def check_98cb4917326c_3 : Rule :=
  ⟨"建筑垃圾治理应当坚持政府主导、市场运作、全程监管、属地管理，", "实行", "减量化", "资源化", ["无害化和谁产生谁承担处置责任"]⟩
theorem rule_98cb4917326c_3 (e : Evidence) :
    review check_98cb4917326c_3 e = .met ↔ confirmed check_98cb4917326c_3 e :=
  met_iff check_98cb4917326c_3 e
example : tests check_98cb4917326c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

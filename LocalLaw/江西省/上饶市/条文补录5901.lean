import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第三条（节选）　婺源传统风貌保护和传承，应当坚持可持续发展理念，遵循科学规划、保护为先、活态传承的原则。
多项原则分项复核
-/
def check_fb85eb19f931_3 : Rule :=
  ⟨"婺源传统风貌保护和传承，应当坚持可持续发展理念，", "遵循", "科学规划", "保护为先", ["活态传承"]⟩
theorem rule_fb85eb19f931_3 (e : Evidence) :
    review check_fb85eb19f931_3 e = .met ↔ confirmed check_fb85eb19f931_3 e :=
  met_iff check_fb85eb19f931_3 e
example : tests check_fb85eb19f931_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市矿区生态修复与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582
原文节选
第三条（节选）　矿区生态修复应当坚持自然恢复与人工修复相结合，遵循因地制宜、科学规划、系统治理、合理利用的原则。
多项原则分项复核
-/
def check_b3860ac16f17_3 : Rule :=
  ⟨"矿区生态修复应当坚持自然恢复与人工修复相结合，", "遵循", "因地制宜", "科学规划", ["系统治理", "合理利用"]⟩
theorem rule_b3860ac16f17_3 (e : Evidence) :
    review check_b3860ac16f17_3 e = .met ↔ confirmed check_b3860ac16f17_3 e :=
  met_iff check_b3860ac16f17_3 e
example : tests check_b3860ac16f17_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第三条（节选）　道路交通安全工作，应当遵循以人为本、预防为主、依法管理、协同共治的原则。
多项原则分项复核
-/
def check_5d7f81370d13_3 : Rule :=
  ⟨"道路交通安全工作，应当", "遵循", "以人为本", "预防为主", ["依法管理", "协同共治"]⟩
theorem rule_5d7f81370d13_3 (e : Evidence) :
    review check_5d7f81370d13_3 e = .met ↔ confirmed check_5d7f81370d13_3 e :=
  met_iff check_5d7f81370d13_3 e
example : tests check_5d7f81370d13_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

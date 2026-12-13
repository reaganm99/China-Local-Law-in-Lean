import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十条（节选）　立法规划和立法计划在执行过程中需要作适当调整的，由常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定。
明示前提的承办核对
-/
def check_1085f4ddfce7_40 : Rule :=
  ⟨"立法规划和立法计划在执行过程中需要作适当调整的", .ifCase, "常务委员会法制工作委员会根据专门委员会和有关方面的建议提出方案，报请主任会议决定"⟩
theorem rule_1085f4ddfce7_40 (e : Evidence) :
    review check_1085f4ddfce7_40 e = .recorded ↔ e.scope check_1085f4ddfce7_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1085f4ddfce7_40 e = .yes ∧ e.office check_1085f4ddfce7_40.handling = .yes ∧
      e.action check_1085f4ddfce7_40.handling = .yes :=
  recorded_iff check_1085f4ddfce7_40 e
example : tests check_1085f4ddfce7_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《衡阳市违法建设防控与查处条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801782470d0613d4e
原文节选
第二十五条（节选）　出现本条例第十五条、第十六条、第十七条规定的情形，由查处部门、乡（镇）人民政府依照《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规处理。
明列事项的承办核对
-/
def check_bb257f50462f_25 : Rule :=
  ⟨"出现本条例第十五条、第十六条、第十七条规定的情形", .matter, "查处部门、乡（镇）人民政府依照《中华人民共和国城乡规划法》《湖南省实施〈中华人民共和国城乡规划法〉办法》等有关法律法规处理"⟩
theorem rule_bb257f50462f_25 (e : Evidence) :
    review check_bb257f50462f_25 e = .recorded ↔ e.scope check_bb257f50462f_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bb257f50462f_25 e = .yes ∧ e.office check_bb257f50462f_25.handling = .yes ∧
      e.action check_bb257f50462f_25.handling = .yes :=
  recorded_iff check_bb257f50462f_25 e
example : tests check_bb257f50462f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

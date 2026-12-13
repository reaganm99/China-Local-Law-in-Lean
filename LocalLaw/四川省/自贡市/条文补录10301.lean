import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《自贡市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db
原文节选
第二十条（节选）　任何单位和个人有权对破坏山体的行为进行劝导和举报，自然资源、城市管理和综合执法等有关主管部门应当依法受理并查处。
权利和义务分句分别核对
-/
def check_4fb45ad8b517_20 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对破坏山体的行为进行劝导和举报"⟩, ⟨"自然资源、城市管理和综合执法等有关主管部门", .duty, "依法受理并查处"⟩⟩
theorem rule_4fb45ad8b517_20 (a b : Evidence) :
    verified check_4fb45ad8b517_20.first a (review check_4fb45ad8b517_20 a b).1 ∧
    verified check_4fb45ad8b517_20.second b (review check_4fb45ad8b517_20 a b).2 :=
  verified_pair check_4fb45ad8b517_20 a b
example : tests check_4fb45ad8b517_20 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
原文节选
第五十一条（节选）　有关的专门委员会和常务委员会法制工作机构可以对报送备案的规章进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_ae10cae5e257_51 : Rule :=
  ⟨⟨"有关的专门委员会和常务委员会法制工作机构", .option, "对报送备案的规章进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_ae10cae5e257_51 (a b : Evidence) :
    verified check_ae10cae5e257_51.first a (review check_ae10cae5e257_51 a b).1 ∧
    verified check_ae10cae5e257_51.second b (review check_ae10cae5e257_51 a b).2 :=
  verified_pair check_ae10cae5e257_51 a b
example : tests check_ae10cae5e257_51 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十四条（节选）　基础教育经费应当专款专用，任何单位和个人不得侵占、挪用。
义务和禁令分句分别核对
-/
def check_807c81afc841_14 : Rule :=
  ⟨⟨"基础教育经费", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "侵占、挪用"⟩⟩
theorem rule_807c81afc841_14 (a b : Evidence) :
    verified check_807c81afc841_14.first a (review check_807c81afc841_14 a b).1 ∧
    verified check_807c81afc841_14.second b (review check_807c81afc841_14 a b).2 :=
  verified_pair check_807c81afc841_14 a b
example : tests check_807c81afc841_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第三十条（节选）　对依法应当由信访机关、行政复议机关、审计机关、监察机关或者其他监督机关处理的事项，行政执法监督机关应当及时移送有关机关处理，并书面告知当事人。
义务和义务分句分别核对
-/
def check_b08768e9fe3f_30 : Rule :=
  ⟨⟨"对依法", .duty, "由信访机关、行政复议机关、审计机关、监察机关或者其他监督机关处理的事项"⟩, ⟨"行政执法监督机关", .duty, "及时移送有关机关处理，并书面告知当事人"⟩⟩
theorem rule_b08768e9fe3f_30 (a b : Evidence) :
    verified check_b08768e9fe3f_30.first a (review check_b08768e9fe3f_30 a b).1 ∧
    verified check_b08768e9fe3f_30.second b (review check_b08768e9fe3f_30 a b).2 :=
  verified_pair check_b08768e9fe3f_30 a b
example : tests check_b08768e9fe3f_30 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十七条（节选）　青年志愿服务事业经费应当专款专用，任何单位和个人不得侵占、私分或者挪用。
义务和禁令分句分别核对
-/
def check_5c67d4ab7ea2_27 : Rule :=
  ⟨⟨"青年志愿服务事业经费", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "侵占、私分或者挪用"⟩⟩
theorem rule_5c67d4ab7ea2_27 (a b : Evidence) :
    verified check_5c67d4ab7ea2_27.first a (review check_5c67d4ab7ea2_27 a b).1 ∧
    verified check_5c67d4ab7ea2_27.second b (review check_5c67d4ab7ea2_27 a b).2 :=
  verified_pair check_5c67d4ab7ea2_27 a b
example : tests check_5c67d4ab7ea2_27 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第三十六条（节选）　城市公共供水企业和自建设施对外供水的企业应当按照国家规定的供水水压标准，保持不间断供水，禁止擅自停止供水。
义务和禁令分句分别核对
-/
def check_0d59ff57251f_36 : Rule :=
  ⟨⟨"城市公共供水企业和自建设施对外供水的企业", .duty, "按照国家规定的供水水压标准，保持不间断供水"⟩, ⟨"", .ban, "擅自停止供水"⟩⟩
theorem rule_0d59ff57251f_36 (a b : Evidence) :
    verified check_0d59ff57251f_36.first a (review check_0d59ff57251f_36 a b).1 ∧
    verified check_0d59ff57251f_36.second b (review check_0d59ff57251f_36 a b).2 :=
  verified_pair check_0d59ff57251f_36 a b
example : tests check_0d59ff57251f_36 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十五条（节选）　特许经营者因建设和维护公共设施需要进入某一地段和建筑物时，应当事先与权利人协商，有关权利人应当提供方便。
义务和义务分句分别核对
-/
def check_e7856c8760e3_25 : Rule :=
  ⟨⟨"特许经营者因建设和维护公共设施需要进入某一地段和建筑物时，", .duty, "事先与权利人协商"⟩, ⟨"有关权利人", .duty, "提供方便"⟩⟩
theorem rule_e7856c8760e3_25 (a b : Evidence) :
    verified check_e7856c8760e3_25.first a (review check_e7856c8760e3_25 a b).1 ∧
    verified check_e7856c8760e3_25.second b (review check_e7856c8760e3_25 a b).2 :=
  verified_pair check_e7856c8760e3_25 a b
example : tests check_e7856c8760e3_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第三十二条（节选）　建筑垃圾不得随意堆放、倾倒，应当交具备相应资质的环境卫生专业单位处置。
禁令和义务分句分别核对
-/
def check_f98936faa82b_32 : Rule :=
  ⟨⟨"建筑垃圾", .ban, "随意堆放、倾倒"⟩, ⟨"", .duty, "交具备相应资质的环境卫生专业单位处置"⟩⟩
theorem rule_f98936faa82b_32 (a b : Evidence) :
    verified check_f98936faa82b_32.first a (review check_f98936faa82b_32 a b).1 ∧
    verified check_f98936faa82b_32.second b (review check_f98936faa82b_32 a b).2 :=
  verified_pair check_f98936faa82b_32 a b
example : tests check_f98936faa82b_32 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《平顶山市河道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836
原文节选
第二十二条（节选）　禁止非管理人员操作河道上的涵闸闸门，禁止任何组织和个人干扰河道管理单位的正常工作。
禁令和禁令分句分别核对
-/
def check_64c74ade5b74_22 : Rule :=
  ⟨⟨"", .ban, "非管理人员操作河道上的涵闸闸门"⟩, ⟨"", .ban, "任何组织和个人干扰河道管理单位的正常工作"⟩⟩
theorem rule_64c74ade5b74_22 (a b : Evidence) :
    verified check_64c74ade5b74_22.first a (review check_64c74ade5b74_22 a b).1 ∧
    verified check_64c74ade5b74_22.second b (review check_64c74ade5b74_22 a b).2 :=
  verified_pair check_64c74ade5b74_22 a b
example : tests check_64c74ade5b74_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

end LocalLaw.Supplement

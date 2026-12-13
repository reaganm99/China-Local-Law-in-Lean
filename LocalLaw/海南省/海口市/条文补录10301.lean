import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第四十四条（节选）　市人大常委会组成人员在市人大常委会会议审议地方性法规案前，可以就地方性法规案中的有关问题进行调查研究，准备审议意见，有关机关应当予以协助。
选项和义务分句分别核对
-/
def check_8857ef91bd5b_44 : Rule :=
  ⟨⟨"市人大常委会组成人员在市人大常委会会议审议地方性法规案前，", .option, "就地方性法规案中的有关问题进行调查研究，准备审议意见"⟩, ⟨"有关机关", .duty, "予以协助"⟩⟩
theorem rule_8857ef91bd5b_44 (a b : Evidence) :
    verified check_8857ef91bd5b_44.first a (review check_8857ef91bd5b_44 a b).1 ∧
    verified check_8857ef91bd5b_44.second b (review check_8857ef91bd5b_44 a b).2 :=
  verified_pair check_8857ef91bd5b_44 a b
example : tests check_8857ef91bd5b_44 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十九条（节选）　严格控制历史文化街区核心保护范围内特色街巷两侧的建筑高度，依法可以新建、扩建、改建的建筑物、构筑物，总高度控制在十五米以下，并保持街巷两侧错落有致的建筑格局；建设控制地带内依法可以新建、扩建、改建的建筑物、构筑物，总高度控制在二十米以下。
选项和选项分句分别核对
-/
def check_606fdc3be4c2_19 : Rule :=
  ⟨⟨"严格控制历史文化街区核心保护范围内特色街巷两侧的建筑高度，依法", .option, "新建、扩建、改建的建筑物、构筑物，总高度控制在十五米以下，并保持街巷两侧错落有致的建筑格局"⟩, ⟨"建设控制地带内依法", .option, "新建、扩建、改建的建筑物、构筑物，总高度控制在二十米以下"⟩⟩
theorem rule_606fdc3be4c2_19 (a b : Evidence) :
    verified check_606fdc3be4c2_19.first a (review check_606fdc3be4c2_19 a b).1 ∧
    verified check_606fdc3be4c2_19.second b (review check_606fdc3be4c2_19 a b).2 :=
  verified_pair check_606fdc3be4c2_19 a b
example : tests check_606fdc3be4c2_19 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第十九条（节选）　承办单位对代表建议、批评和意见应当进行研究分析，拟定办理工作方案；对代表建议、批评和意见中提出的主要问题或者同类问题，应当统一研究，提出解决措施并答复代表。
义务和义务分句分别核对
-/
def check_880eefcdc7c9_19 : Rule :=
  ⟨⟨"承办单位对代表建议、批评和意见", .duty, "进行研究分析，拟定办理工作方案"⟩, ⟨"对代表建议、批评和意见中提出的主要问题或者同类问题，", .duty, "统一研究，提出解决措施并答复代表"⟩⟩
theorem rule_880eefcdc7c9_19 (a b : Evidence) :
    verified check_880eefcdc7c9_19.first a (review check_880eefcdc7c9_19 a b).1 ∧
    verified check_880eefcdc7c9_19.second b (review check_880eefcdc7c9_19 a b).2 :=
  verified_pair check_880eefcdc7c9_19 a b
example : tests check_880eefcdc7c9_19 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第二十四条（节选）　禁止犬只进入的场所，应当设置禁入标识。
禁令和义务分句分别核对
-/
def check_764cad82d8c7_24 : Rule :=
  ⟨⟨"", .ban, "犬只进入的场所"⟩, ⟨"", .duty, "设置禁入标识"⟩⟩
theorem rule_764cad82d8c7_24 (a b : Evidence) :
    verified check_764cad82d8c7_24.first a (review check_764cad82d8c7_24 a b).1 ∧
    verified check_764cad82d8c7_24.second b (review check_764cad82d8c7_24 a b).2 :=
  verified_pair check_764cad82d8c7_24 a b
example : tests check_764cad82d8c7_24 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十六条（节选）　市人民政府制定规章，应当广泛听取有关机关、组织和公民的意见，可以采取召开座谈会、论证会、听证会等多种形式。
义务和选项分句分别核对
-/
def check_c616770fb9e7_56 : Rule :=
  ⟨⟨"市人民政府制定规章，", .duty, "广泛听取有关机关、组织和公民的意见"⟩, ⟨"", .option, "采取召开座谈会、论证会、听证会等多种形式"⟩⟩
theorem rule_c616770fb9e7_56 (a b : Evidence) :
    verified check_c616770fb9e7_56.first a (review check_c616770fb9e7_56 a b).1 ∧
    verified check_c616770fb9e7_56.second b (review check_c616770fb9e7_56 a b).2 :=
  verified_pair check_c616770fb9e7_56 a b
example : tests check_c616770fb9e7_56 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement

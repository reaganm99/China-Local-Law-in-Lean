import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八十八条（节选）　市人民代表大会有关专门委员会和常务委员会工作机构可以对报送备案的规章及规范性文件进行主动审查，并可以根据需要进行专项审查。
选项和选项分句分别核对
-/
def check_d623301e6458_88 : Rule :=
  ⟨⟨"市人民代表大会有关专门委员会和常务委员会工作机构", .option, "对报送备案的规章及规范性文件进行主动审查"⟩, ⟨"并", .option, "根据需要进行专项审查"⟩⟩
theorem rule_d623301e6458_88 (a b : Evidence) :
    verified check_d623301e6458_88.first a (review check_d623301e6458_88 a b).1 ∧
    verified check_d623301e6458_88.second b (review check_d623301e6458_88 a b).2 :=
  verified_pair check_d623301e6458_88 a b
example : tests check_d623301e6458_88 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十条（节选）　市、县（区）人民政府应当根据环境容量和污染状况等因素合理规划倭肯河流域内的产业布局，新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当遵守国家和省有关建设项目环境保护管理规定。
义务和义务分句分别核对
-/
def check_4f04aee2ba23_20 : Rule :=
  ⟨⟨"市、县（区）人民政府", .duty, "根据环境容量和污染状况等因素合理规划倭肯河流域内的产业布局，新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施"⟩, ⟨"", .duty, "遵守国家和省有关建设项目环境保护管理规定"⟩⟩
theorem rule_4f04aee2ba23_20 (a b : Evidence) :
    verified check_4f04aee2ba23_20.first a (review check_4f04aee2ba23_20 a b).1 ∧
    verified check_4f04aee2ba23_20.second b (review check_4f04aee2ba23_20 a b).2 :=
  verified_pair check_4f04aee2ba23_20 a b
example : tests check_4f04aee2ba23_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement

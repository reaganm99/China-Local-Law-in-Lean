import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第六十五条（节选）　常务委员会会议对撤销规章的议案、建议进行审议时，市人民政府应当派有关负责人员到会听取意见，回答询问，并可以书面陈述意见。
义务和选项分句分别核对
-/
def check_a97c2fdcdf8b_65 : Rule :=
  ⟨⟨"常务委员会会议对撤销规章的议案、建议进行审议时，市人民政府", .duty, "派有关负责人员到会听取意见，回答询问"⟩, ⟨"并", .option, "书面陈述意见"⟩⟩
theorem rule_a97c2fdcdf8b_65 (a b : Evidence) :
    verified check_a97c2fdcdf8b_65.first a (review check_a97c2fdcdf8b_65 a b).1 ∧
    verified check_a97c2fdcdf8b_65.second b (review check_a97c2fdcdf8b_65 a b).2 :=
  verified_pair check_a97c2fdcdf8b_65 a b
example : tests check_a97c2fdcdf8b_65 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第十条（节选）　本市按照国家有关规定依法禁止和限制生产、销售、使用不可降解一次性塑料、泡沫制品，各类商品的生产者和销售者应当严格执行国家对限制产品过度包装的标准和要求，减少包装材料的过度使用和包装性废物的产生。
禁令和义务分句分别核对
-/
def check_cbaa54626751_10 : Rule :=
  ⟨⟨"本市按照国家有关规定依法", .ban, "和限制生产、销售、使用不可降解一次性塑料、泡沫制品"⟩, ⟨"各类商品的生产者和销售者", .duty, "严格执行国家对限制产品过度包装的标准和要求，减少包装材料的过度使用和包装性废物的产生"⟩⟩
theorem rule_cbaa54626751_10 (a b : Evidence) :
    verified check_cbaa54626751_10.first a (review check_cbaa54626751_10 a b).1 ∧
    verified check_cbaa54626751_10.second b (review check_cbaa54626751_10 a b).2 :=
  verified_pair check_cbaa54626751_10 a b
example : tests check_cbaa54626751_10 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

end LocalLaw.Supplement

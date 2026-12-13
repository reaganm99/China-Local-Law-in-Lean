import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第十一条（节选）　准保护区内禁止下列行为：(一)新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目；(二)向水体排放油类、酸液、碱液及其他污染水体的废液；
按引导语核对前两项禁止事项
-/
def check_2b5c4e9dd3b9_11 : Rule :=
  ⟨"准保护区内禁止下列行为", .ban, "新建、扩建对水体污染严重的建设项目，改建增加排污量的建设项目", "向水体排放油类、酸液、碱液及其他污染水体的废液"⟩
theorem rule_2b5c4e9dd3b9_11 (e : Evidence) (i : Position) :
    review check_2b5c4e9dd3b9_11 e i = .prohibited ↔
    e.applies check_2b5c4e9dd3b9_11 i (words check_2b5c4e9dd3b9_11 i) = .yes ∧
    e.fact check_2b5c4e9dd3b9_11 i (words check_2b5c4e9dd3b9_11 i) = .yes :=
  positive_iff check_2b5c4e9dd3b9_11 e i
example : tests check_2b5c4e9dd3b9_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第九条（节选）　农村房屋建设选址应当避让下列区域：（一）行洪、泄洪通道，堤防和护堤地；（二）公路建筑控制区、铁路建筑限界范围；
按引导语核对前两项的归属
-/
def check_62e80ebdc2cd_9 : Rule :=
  ⟨"农村房屋建设选址应当避让下列区域", .member, "行洪、泄洪通道，堤防和护堤地", "公路建筑控制区、铁路建筑限界范围"⟩
theorem rule_62e80ebdc2cd_9 (e : Evidence) (i : Position) :
    review check_62e80ebdc2cd_9 e i = .listed ↔
    e.applies check_62e80ebdc2cd_9 i (words check_62e80ebdc2cd_9 i) = .yes ∧
    e.fact check_62e80ebdc2cd_9 i (words check_62e80ebdc2cd_9 i) = .yes :=
  positive_iff check_62e80ebdc2cd_9 e i
example : tests check_62e80ebdc2cd_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第九条（节选）　公民应当维护公共环境卫生，遵守下列规范：（一）爱护公共环境卫生，不随地吐痰、便溺；（二）分类投放生活垃圾，不乱扔果皮、纸屑、烟头等废弃物；
按引导语核对前两项义务
-/
def check_67b52c40a270_9 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列规范", .must, "爱护公共环境卫生，不随地吐痰、便溺", "分类投放生活垃圾，不乱扔果皮、纸屑、烟头等废弃物"⟩
theorem rule_67b52c40a270_9 (e : Evidence) (i : Position) :
    review check_67b52c40a270_9 e i = .fulfilled ↔
    e.applies check_67b52c40a270_9 i (words check_67b52c40a270_9 i) = .yes ∧
    e.fact check_67b52c40a270_9 i (words check_67b52c40a270_9 i) = .yes :=
  positive_iff check_67b52c40a270_9 e i
example : tests check_67b52c40a270_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement

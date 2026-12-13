import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《文山壮族苗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
原文节选
第十六条（节选）　农业生产经营者应当推广使用生态环保、绿色安全的农业生产技术，促进农业环境改善。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9aa647760df_16 : Rule :=
  ⟨"农业生产经营者", "农业生产经营者", "", "推广使用生态环保、绿色安全的农业生产技术，促进农业环境改善", .duty⟩
theorem rule_f9aa647760df_16 (e : Evidence) :
    review check_f9aa647760df_16 e = outcome check_f9aa647760df_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9aa647760df_16.context = .yes ∧ e.party check_f9aa647760df_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9aa647760df_16.action = .yes ∧ qualification check_f9aa647760df_16 e = .yes :=
  review_iff check_f9aa647760df_16 e
example : tests check_f9aa647760df_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第四条（节选）　自治州、县（市）人民政府应当将养犬管理工作纳入社会治理工作体系，建立养犬管理工作协调机制和执法联动机制，保障养犬管理工作所需经费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_448475a3e855_4 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "", "将养犬管理工作纳入社会治理工作体系，建立养犬管理工作协调机制和执法联动机制，保障养犬管理工作所需经费", .duty⟩
theorem rule_448475a3e855_4 (e : Evidence) :
    review check_448475a3e855_4 e = outcome check_448475a3e855_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_448475a3e855_4.context = .yes ∧ e.party check_448475a3e855_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_448475a3e855_4.action = .yes ∧ qualification check_448475a3e855_4 e = .yes :=
  review_iff check_448475a3e855_4 e
example : tests check_448475a3e855_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十七条（节选）　取用水单位在紧急情况下需要实施洪水调度时，应当报县（市）级以上防汛指挥机构批准，协同做好应急相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f296c1890c0_17 : Rule :=
  ⟨"取用水单位在紧急情况下需要实施洪水调度时，", "本分句依上下文确定的适用主体", "", "报县（市）级以上防汛指挥机构批准，协同做好应急相关工作", .duty⟩
theorem rule_9f296c1890c0_17 (e : Evidence) :
    review check_9f296c1890c0_17 e = outcome check_9f296c1890c0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_17.context = .yes ∧ e.party check_9f296c1890c0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_17.action = .yes ∧ qualification check_9f296c1890c0_17 e = .yes :=
  review_iff check_9f296c1890c0_17 e
example : tests check_9f296c1890c0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二十六条（节选）　自治州和有关县（市）人民政府，应当采取工程、生物、行政等措施，对盘龙河、普者黑、浴仙湖、差黑海、老乌海等重要河湖实施生态保护与治理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9f296c1890c0_26 : Rule :=
  ⟨"自治州和有关县（市）人民政府，", "本分句依上下文确定的适用主体", "", "采取工程、生物、行政等措施，对盘龙河、普者黑、浴仙湖、差黑海、老乌海等重要河湖实施生态保护与治理", .duty⟩
theorem rule_9f296c1890c0_26 (e : Evidence) :
    review check_9f296c1890c0_26 e = outcome check_9f296c1890c0_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f296c1890c0_26.context = .yes ∧ e.party check_9f296c1890c0_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f296c1890c0_26.action = .yes ∧ qualification check_9f296c1890c0_26 e = .yes :=
  review_iff check_9f296c1890c0_26 e
example : tests check_9f296c1890c0_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

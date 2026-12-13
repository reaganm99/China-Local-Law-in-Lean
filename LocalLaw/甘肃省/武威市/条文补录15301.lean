import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十四条（节选）　市人民代表大会常务委员会对已经公布实施的地方性法规，根据立法目的，结合经济社会需求，应当在一定期限内对法规的立法质量、实施绩效、存在问题及其影响因素等进行立法后评估。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2655412843ea_64 : Rule :=
  ⟨"市人民代表大会常务委员会对已经公布实施的地方性法规，根据立法目的，结合经济社会需求，", "本分句依上下文确定的适用主体", "", "在一定期限内对法规的立法质量、实施绩效、存在问题及其影响因素等进行立法后评估", .duty⟩
theorem rule_2655412843ea_64 (e : Evidence) :
    review check_2655412843ea_64 e = outcome check_2655412843ea_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_2655412843ea_64.context = .yes ∧ e.party check_2655412843ea_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2655412843ea_64.action = .yes ∧ qualification check_2655412843ea_64 e = .yes :=
  review_iff check_2655412843ea_64 e
example : tests check_2655412843ea_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第二十条（节选）　车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所和居民住宅小区应当按照消防技术标准设置集中或者相对集中的电动车停放、充电场所，设置符合用电安全要求的充电设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c4522fdc9e03_20 : Rule :=
  ⟨"车站、医院、商场、学校、展览馆、影剧院、体育场馆、公园等公共建筑、公共场所和居民住宅小区", "本分句依上下文确定的适用主体", "", "按照消防技术标准设置集中或者相对集中的电动车停放、充电场所，设置符合用电安全要求的充电设施", .duty⟩
theorem rule_c4522fdc9e03_20 (e : Evidence) :
    review check_c4522fdc9e03_20 e = outcome check_c4522fdc9e03_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c4522fdc9e03_20.context = .yes ∧ e.party check_c4522fdc9e03_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c4522fdc9e03_20.action = .yes ∧ qualification check_c4522fdc9e03_20 e = .yes :=
  review_iff check_c4522fdc9e03_20 e
example : tests check_c4522fdc9e03_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三十一条（节选）　城市管理、交通运输、卫生健康、生态环境、水利、林业、市场监督管理、商务、民政、公安、文化广电新闻出版旅游、教育体育等部门,应当在履职过程中制止、查处相关领域的不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_380079c54302_31 : Rule :=
  ⟨"城市管理、交通运输、卫生健康、生态环境、水利、林业、市场监督管理、商务、民政、公安、文化广电新闻出版旅游、教育体育等部门,", "本分句依上下文确定的适用主体", "", "在履职过程中制止、查处相关领域的不文明行为", .duty⟩
theorem rule_380079c54302_31 (e : Evidence) :
    review check_380079c54302_31 e = outcome check_380079c54302_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_380079c54302_31.context = .yes ∧ e.party check_380079c54302_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_380079c54302_31.action = .yes ∧ qualification check_380079c54302_31 e = .yes :=
  review_iff check_380079c54302_31 e
example : tests check_380079c54302_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第二十一条（节选）　宜春明月山管委会应当保护宜春明月山景区内生物物种资源，维护宜春明月山景区的生物多样性和特有性，对华木莲、红豆杉等珍稀古树名木开展定期监测，设立保护标志，落实保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_18a097ee3813_21 : Rule :=
  ⟨"宜春明月山管委会", "本分句依上下文确定的适用主体", "", "保护宜春明月山景区内生物物种资源，维护宜春明月山景区的生物多样性和特有性，对华木莲、红豆杉等珍稀古树名木开展定期监测，设立保护标志，落实保护措施", .duty⟩
theorem rule_18a097ee3813_21 (e : Evidence) :
    review check_18a097ee3813_21 e = outcome check_18a097ee3813_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_18a097ee3813_21.context = .yes ∧ e.party check_18a097ee3813_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18a097ee3813_21.action = .yes ∧ qualification check_18a097ee3813_21 e = .yes :=
  review_iff check_18a097ee3813_21 e
example : tests check_18a097ee3813_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

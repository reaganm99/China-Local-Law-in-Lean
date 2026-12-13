import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第九条（节选）　台湾同胞可以投资国家禁止之外的各类行业项目。
分句前提与独立选择许可核查
-/
def check_c72ec35c080a_9 : Rule :=
  ⟨"台湾同胞", "本分句依上下文确定的适用主体", "", "投资国家禁止之外的各类行业项目", .choice⟩
theorem rule_c72ec35c080a_9 (e : Evidence) :
    review check_c72ec35c080a_9 e = outcome check_c72ec35c080a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ec35c080a_9.context = .yes ∧ e.party check_c72ec35c080a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ec35c080a_9.action = .yes ∧ qualification check_c72ec35c080a_9 e = .yes :=
  review_iff check_c72ec35c080a_9 e
example : tests check_c72ec35c080a_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第二十四条（节选）　督学实施经常性督导可以不事先通知学校；
分句前提与独立选择许可核查
-/
def check_96bc2f7f8a28_24 : Rule :=
  ⟨"督学实施经常性督导", "本分句依上下文确定的适用主体", "", "不事先通知学校", .choice⟩
theorem rule_96bc2f7f8a28_24 (e : Evidence) :
    review check_96bc2f7f8a28_24 e = outcome check_96bc2f7f8a28_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_96bc2f7f8a28_24.context = .yes ∧ e.party check_96bc2f7f8a28_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96bc2f7f8a28_24.action = .yes ∧ qualification check_96bc2f7f8a28_24 e = .yes :=
  review_iff check_96bc2f7f8a28_24 e
example : tests check_96bc2f7f8a28_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十二条（节选）　在河道管理范围内从事下列影响防洪安全的活动，必须经县级以上地方人民政府水行政主管部门批准；
分句前提与独立义务核查
-/
def check_f0948cd3f72e_22 : Rule :=
  ⟨"在河道管理范围内从事下列影响防洪安全的活动，", "本分句依上下文确定的适用主体", "", "经县级以上地方人民政府水行政主管部门批准", .duty⟩
theorem rule_f0948cd3f72e_22 (e : Evidence) :
    review check_f0948cd3f72e_22 e = outcome check_f0948cd3f72e_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0948cd3f72e_22.context = .yes ∧ e.party check_f0948cd3f72e_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0948cd3f72e_22.action = .yes ∧ qualification check_f0948cd3f72e_22 e = .yes :=
  review_iff check_f0948cd3f72e_22 e
example : tests check_f0948cd3f72e_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

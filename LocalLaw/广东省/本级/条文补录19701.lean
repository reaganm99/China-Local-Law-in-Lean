import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第四十三条（节选）　县级以上人民政府化妆品监督管理部门应当对化妆品进行定期或者不定期的抽样检验，并依据有关规定公布检验结果，不得免检。
分句前提与独立义务核查
-/
def check_da649505dfcc_43 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府化妆品监督管理部门", "", "对化妆品进行定期或者不定期的抽样检验", .duty⟩
theorem rule_da649505dfcc_43 (e : Evidence) :
    review check_da649505dfcc_43 e = outcome check_da649505dfcc_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_da649505dfcc_43.context = .yes ∧ e.party check_da649505dfcc_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da649505dfcc_43.action = .yes ∧ qualification check_da649505dfcc_43 e = .yes :=
  review_iff check_da649505dfcc_43 e
example : tests check_da649505dfcc_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第四条（节选）　全省划定的基本农田应当占本省行政区域内耕地总面积的百分之八十以上，市、县（区）、乡（镇）级基本农田的具体数量指标，由上一级人民政府逐级分解下达。
分句前提与独立义务核查
-/
def check_7d307a6cf9f1_4 : Rule :=
  ⟨"全省划定的基本农田", "本分句依上下文确定的适用主体", "", "占本省行政区域内耕地总面积的百分之八十以上", .duty⟩
theorem rule_7d307a6cf9f1_4 (e : Evidence) :
    review check_7d307a6cf9f1_4 e = outcome check_7d307a6cf9f1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d307a6cf9f1_4.context = .yes ∧ e.party check_7d307a6cf9f1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d307a6cf9f1_4.action = .yes ∧ qualification check_7d307a6cf9f1_4 e = .yes :=
  review_iff check_7d307a6cf9f1_4 e
example : tests check_7d307a6cf9f1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十三条（节选）　华侨、归侨、侨眷私有房屋的所有权受法律保护。
分句前提与独立行权核查
-/
def check_a17c065ff8c9_13 : Rule :=
  ⟨"华侨、归侨、侨眷私有房屋的所", "本分句依上下文确定的适用主体", "", "受法律保护", .right⟩
theorem rule_a17c065ff8c9_13 (e : Evidence) :
    review check_a17c065ff8c9_13 e = outcome check_a17c065ff8c9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a17c065ff8c9_13.context = .yes ∧ e.party check_a17c065ff8c9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a17c065ff8c9_13.action = .yes ∧ qualification check_a17c065ff8c9_13 e = .yes :=
  review_iff check_a17c065ff8c9_13 e
example : tests check_a17c065ff8c9_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广东省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c81208f18581d
原文节选
第十九条（节选）　中标人应当在取得河道采砂许可证及依法办理交通运输、海事等部门的有关手续后方可作业。
分句前提与独立义务核查
-/
def check_bdb86caab565_19 : Rule :=
  ⟨"中标人", "本分句依上下文确定的适用主体", "", "在取得河道采砂许可证及依法办理交通运输、海事等部门的有关手续后方可作业", .duty⟩
theorem rule_bdb86caab565_19 (e : Evidence) :
    review check_bdb86caab565_19 e = outcome check_bdb86caab565_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb86caab565_19.context = .yes ∧ e.party check_bdb86caab565_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb86caab565_19.action = .yes ∧ qualification check_bdb86caab565_19 e = .yes :=
  review_iff check_bdb86caab565_19 e
example : tests check_bdb86caab565_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广东省规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e5addd50ec
原文节选
第三条（节选）　对违反行政管理秩序的同一行为，地级以上市人民政府制定的规章设定的罚款数额不得超过省人民政府制定的规章设定的罚款数额。
分句前提与独立禁止事项核查
-/
def check_f6c9033a54ef_3 : Rule :=
  ⟨"对违反行政管理秩序的同一行为，地级以上市人民政府制定的规章设定的罚款数额", "本分句依上下文确定的适用主体", "", "超过省人民政府制定的规章设定的罚款数额", .ban⟩
theorem rule_f6c9033a54ef_3 (e : Evidence) :
    review check_f6c9033a54ef_3 e = outcome check_f6c9033a54ef_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c9033a54ef_3.context = .yes ∧ e.party check_f6c9033a54ef_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c9033a54ef_3.action = .yes ∧ qualification check_f6c9033a54ef_3 e = .yes :=
  review_iff check_f6c9033a54ef_3 e
example : tests check_f6c9033a54ef_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement

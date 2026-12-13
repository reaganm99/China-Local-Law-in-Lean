import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化营口实践提供法治基础。
应为事项正反记录核对
-/
def check_0bcc604ae9f4_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化营口实践提供法治基础"⟩
theorem rule_0bcc604ae9f4_4 (e : Evidence) :
    (review check_0bcc604ae9f4_4 e = present check_0bcc604ae9f4_4.mode ↔ eligible check_0bcc604ae9f4_4 e ∧
      e.confirms check_0bcc604ae9f4_4.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_4.conduct = .no) ∧
    (review check_0bcc604ae9f4_4 e = absent check_0bcc604ae9f4_4.mode ↔ eligible check_0bcc604ae9f4_4 e ∧
      e.confirms check_0bcc604ae9f4_4.conduct = .no ∧ e.refutes check_0bcc604ae9f4_4.conduct = .yes) ∧
    (review check_0bcc604ae9f4_4 e = .conflict ↔ eligible check_0bcc604ae9f4_4 e ∧
      e.confirms check_0bcc604ae9f4_4.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_4.conduct = .yes) :=
  outcomes check_0bcc604ae9f4_4 e
example : tests check_0bcc604ae9f4_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第九条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_0bcc604ae9f4_9 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_0bcc604ae9f4_9 (e : Evidence) :
    (review check_0bcc604ae9f4_9 e = present check_0bcc604ae9f4_9.mode ↔ eligible check_0bcc604ae9f4_9 e ∧
      e.confirms check_0bcc604ae9f4_9.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_9.conduct = .no) ∧
    (review check_0bcc604ae9f4_9 e = absent check_0bcc604ae9f4_9.mode ↔ eligible check_0bcc604ae9f4_9 e ∧
      e.confirms check_0bcc604ae9f4_9.conduct = .no ∧ e.refutes check_0bcc604ae9f4_9.conduct = .yes) ∧
    (review check_0bcc604ae9f4_9 e = .conflict ↔ eligible check_0bcc604ae9f4_9 e ∧
      e.confirms check_0bcc604ae9f4_9.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_9.conduct = .yes) :=
  outcomes check_0bcc604ae9f4_9 e
example : tests check_0bcc604ae9f4_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十四条（节选）　起草地方性法规草案应当广泛听取国家机关、组织、市人民代表大会代表和社会公众的意见。
应为事项正反记录核对
-/
def check_0bcc604ae9f4_24 : Rule :=
  ⟨"起草地方性法规草案", .duty, "广泛听取国家机关、组织、市人民代表大会代表和社会公众的意见"⟩
theorem rule_0bcc604ae9f4_24 (e : Evidence) :
    (review check_0bcc604ae9f4_24 e = present check_0bcc604ae9f4_24.mode ↔ eligible check_0bcc604ae9f4_24 e ∧
      e.confirms check_0bcc604ae9f4_24.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_24.conduct = .no) ∧
    (review check_0bcc604ae9f4_24 e = absent check_0bcc604ae9f4_24.mode ↔ eligible check_0bcc604ae9f4_24 e ∧
      e.confirms check_0bcc604ae9f4_24.conduct = .no ∧ e.refutes check_0bcc604ae9f4_24.conduct = .yes) ∧
    (review check_0bcc604ae9f4_24 e = .conflict ↔ eligible check_0bcc604ae9f4_24 e ∧
      e.confirms check_0bcc604ae9f4_24.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_24.conduct = .yes) :=
  outcomes check_0bcc604ae9f4_24 e
example : tests check_0bcc604ae9f4_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第七十条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_0bcc604ae9f4_70 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_0bcc604ae9f4_70 (e : Evidence) :
    (review check_0bcc604ae9f4_70 e = present check_0bcc604ae9f4_70.mode ↔ eligible check_0bcc604ae9f4_70 e ∧
      e.confirms check_0bcc604ae9f4_70.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_70.conduct = .no) ∧
    (review check_0bcc604ae9f4_70 e = absent check_0bcc604ae9f4_70.mode ↔ eligible check_0bcc604ae9f4_70 e ∧
      e.confirms check_0bcc604ae9f4_70.conduct = .no ∧ e.refutes check_0bcc604ae9f4_70.conduct = .yes) ∧
    (review check_0bcc604ae9f4_70 e = .conflict ↔ eligible check_0bcc604ae9f4_70 e ∧
      e.confirms check_0bcc604ae9f4_70.conduct = .yes ∧ e.refutes check_0bcc604ae9f4_70.conduct = .yes) :=
  outcomes check_0bcc604ae9f4_70 e
example : tests check_0bcc604ae9f4_70 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十五条（节选）　已办理暂停供热的热用户需要恢复供热的，应当在供热期开始前或者按照供热用热合同的约定到供热单位办理恢复供热手续，及时交纳热费。
应为事项正反记录核对
-/
def check_1c75d3640d9e_25 : Rule :=
  ⟨"已办理暂停供热的热用户需要恢复供热的，", .duty, "在供热期开始前或者按照供热用热合同的约定到供热单位办理恢复供热手续，及时交纳热费"⟩
theorem rule_1c75d3640d9e_25 (e : Evidence) :
    (review check_1c75d3640d9e_25 e = present check_1c75d3640d9e_25.mode ↔ eligible check_1c75d3640d9e_25 e ∧
      e.confirms check_1c75d3640d9e_25.conduct = .yes ∧ e.refutes check_1c75d3640d9e_25.conduct = .no) ∧
    (review check_1c75d3640d9e_25 e = absent check_1c75d3640d9e_25.mode ↔ eligible check_1c75d3640d9e_25 e ∧
      e.confirms check_1c75d3640d9e_25.conduct = .no ∧ e.refutes check_1c75d3640d9e_25.conduct = .yes) ∧
    (review check_1c75d3640d9e_25 e = .conflict ↔ eligible check_1c75d3640d9e_25 e ∧
      e.confirms check_1c75d3640d9e_25.conduct = .yes ∧ e.refutes check_1c75d3640d9e_25.conduct = .yes) :=
  outcomes check_1c75d3640d9e_25 e
example : tests check_1c75d3640d9e_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十九条（节选）　热用户对供热期限和温度有特殊需求的，可以与供热单位另行约定。
可选事项正反记录核对
-/
def check_1c75d3640d9e_29 : Rule :=
  ⟨"热用户对供热期限和温度有特殊需求的，", .choice, "与供热单位另行约定"⟩
theorem rule_1c75d3640d9e_29 (e : Evidence) :
    (review check_1c75d3640d9e_29 e = present check_1c75d3640d9e_29.mode ↔ eligible check_1c75d3640d9e_29 e ∧
      e.confirms check_1c75d3640d9e_29.conduct = .yes ∧ e.refutes check_1c75d3640d9e_29.conduct = .no) ∧
    (review check_1c75d3640d9e_29 e = absent check_1c75d3640d9e_29.mode ↔ eligible check_1c75d3640d9e_29 e ∧
      e.confirms check_1c75d3640d9e_29.conduct = .no ∧ e.refutes check_1c75d3640d9e_29.conduct = .yes) ∧
    (review check_1c75d3640d9e_29 e = .conflict ↔ eligible check_1c75d3640d9e_29 e ∧
      e.confirms check_1c75d3640d9e_29.conduct = .yes ∧ e.refutes check_1c75d3640d9e_29.conduct = .yes) :=
  outcomes check_1c75d3640d9e_29 e
example : tests check_1c75d3640d9e_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三条（节选）　河流水污染防治应当坚持保护优先、预防为主、减排与增容结合、综合治理、社会参与、损害担责的原则，严格控制工业污染、城镇生活污染、防治农业农村面源污染，积极推进生态治理工程建设，预防、控制与减少水环境污染和水生态破坏，提升河流水环境承载力。
应为事项正反记录核对
-/
def check_9fe317f3f6e9_3 : Rule :=
  ⟨"河流水污染防治", .duty, "坚持保护优先、预防为主、减排与增容结合、综合治理、社会参与、损害担责的原则，严格控制工业污染、城镇生活污染、防治农业农村面源污染，积极推进生态治理工程建设，预防、控制与减少水环境污染和水生态破坏，提升河流水环境承载力"⟩
theorem rule_9fe317f3f6e9_3 (e : Evidence) :
    (review check_9fe317f3f6e9_3 e = present check_9fe317f3f6e9_3.mode ↔ eligible check_9fe317f3f6e9_3 e ∧
      e.confirms check_9fe317f3f6e9_3.conduct = .yes ∧ e.refutes check_9fe317f3f6e9_3.conduct = .no) ∧
    (review check_9fe317f3f6e9_3 e = absent check_9fe317f3f6e9_3.mode ↔ eligible check_9fe317f3f6e9_3 e ∧
      e.confirms check_9fe317f3f6e9_3.conduct = .no ∧ e.refutes check_9fe317f3f6e9_3.conduct = .yes) ∧
    (review check_9fe317f3f6e9_3 e = .conflict ↔ eligible check_9fe317f3f6e9_3 e ∧
      e.confirms check_9fe317f3f6e9_3.conduct = .yes ∧ e.refutes check_9fe317f3f6e9_3.conduct = .yes) :=
  outcomes check_9fe317f3f6e9_3 e
example : tests check_9fe317f3f6e9_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

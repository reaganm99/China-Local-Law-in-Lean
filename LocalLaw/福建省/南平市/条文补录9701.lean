import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第五条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_650a97aa7304_5 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_650a97aa7304_5 (e : Evidence) :
    (review check_650a97aa7304_5 e = present check_650a97aa7304_5.mode ↔ eligible check_650a97aa7304_5 e ∧
      e.confirms check_650a97aa7304_5.conduct = .yes ∧ e.refutes check_650a97aa7304_5.conduct = .no) ∧
    (review check_650a97aa7304_5 e = absent check_650a97aa7304_5.mode ↔ eligible check_650a97aa7304_5 e ∧
      e.confirms check_650a97aa7304_5.conduct = .no ∧ e.refutes check_650a97aa7304_5.conduct = .yes) ∧
    (review check_650a97aa7304_5 e = .conflict ↔ eligible check_650a97aa7304_5 e ∧
      e.confirms check_650a97aa7304_5.conduct = .yes ∧ e.refutes check_650a97aa7304_5.conduct = .yes) :=
  outcomes check_650a97aa7304_5 e
example : tests check_650a97aa7304_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第五十二条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_650a97aa7304_52 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_650a97aa7304_52 (e : Evidence) :
    (review check_650a97aa7304_52 e = present check_650a97aa7304_52.mode ↔ eligible check_650a97aa7304_52 e ∧
      e.confirms check_650a97aa7304_52.conduct = .yes ∧ e.refutes check_650a97aa7304_52.conduct = .no) ∧
    (review check_650a97aa7304_52 e = absent check_650a97aa7304_52.mode ↔ eligible check_650a97aa7304_52 e ∧
      e.confirms check_650a97aa7304_52.conduct = .no ∧ e.refutes check_650a97aa7304_52.conduct = .yes) ∧
    (review check_650a97aa7304_52 e = .conflict ↔ eligible check_650a97aa7304_52 e ∧
      e.confirms check_650a97aa7304_52.conduct = .yes ∧ e.refutes check_650a97aa7304_52.conduct = .yes) :=
  outcomes check_650a97aa7304_52 e
example : tests check_650a97aa7304_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第二十二条（节选）　科技特派员服务对象应当为科技特派员履行职责提供必要的工作和生活条件，配合申报实施科技计划项目，协助相关部门做好科技特派员日常管理、考核评价等工作。
应为事项正反记录核对
-/
def check_1337f75b0e61_22 : Rule :=
  ⟨"科技特派员服务对象", .duty, "为科技特派员履行职责提供必要的工作和生活条件，配合申报实施科技计划项目，协助相关部门做好科技特派员日常管理、考核评价等工作"⟩
theorem rule_1337f75b0e61_22 (e : Evidence) :
    (review check_1337f75b0e61_22 e = present check_1337f75b0e61_22.mode ↔ eligible check_1337f75b0e61_22 e ∧
      e.confirms check_1337f75b0e61_22.conduct = .yes ∧ e.refutes check_1337f75b0e61_22.conduct = .no) ∧
    (review check_1337f75b0e61_22 e = absent check_1337f75b0e61_22.mode ↔ eligible check_1337f75b0e61_22 e ∧
      e.confirms check_1337f75b0e61_22.conduct = .no ∧ e.refutes check_1337f75b0e61_22.conduct = .yes) ∧
    (review check_1337f75b0e61_22 e = .conflict ↔ eligible check_1337f75b0e61_22 e ∧
      e.confirms check_1337f75b0e61_22.conduct = .yes ∧ e.refutes check_1337f75b0e61_22.conduct = .yes) :=
  outcomes check_1337f75b0e61_22 e
example : tests check_1337f75b0e61_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十条（节选）　历史建筑保护责任人应当按照保护图则和修缮技术规范的要求对历史建筑进行维护、修缮和使用。
应为事项正反记录核对
-/
def check_9db674fea313_30 : Rule :=
  ⟨"历史建筑保护责任人", .duty, "按照保护图则和修缮技术规范的要求对历史建筑进行维护、修缮和使用"⟩
theorem rule_9db674fea313_30 (e : Evidence) :
    (review check_9db674fea313_30 e = present check_9db674fea313_30.mode ↔ eligible check_9db674fea313_30 e ∧
      e.confirms check_9db674fea313_30.conduct = .yes ∧ e.refutes check_9db674fea313_30.conduct = .no) ∧
    (review check_9db674fea313_30 e = absent check_9db674fea313_30.mode ↔ eligible check_9db674fea313_30 e ∧
      e.confirms check_9db674fea313_30.conduct = .no ∧ e.refutes check_9db674fea313_30.conduct = .yes) ∧
    (review check_9db674fea313_30 e = .conflict ↔ eligible check_9db674fea313_30 e ∧
      e.confirms check_9db674fea313_30.conduct = .yes ∧ e.refutes check_9db674fea313_30.conduct = .yes) :=
  outcomes check_9db674fea313_30 e
example : tests check_9db674fea313_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

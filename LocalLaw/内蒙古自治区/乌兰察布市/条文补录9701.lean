import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第五条（节选）　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释等多种形式，增强立法的系统性、整体性、协同性、时效性。
应为事项正反记录核对
-/
def check_0250b44c6cf1_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_0250b44c6cf1_5 (e : Evidence) :
    (review check_0250b44c6cf1_5 e = present check_0250b44c6cf1_5.mode ↔ eligible check_0250b44c6cf1_5 e ∧
      e.confirms check_0250b44c6cf1_5.conduct = .yes ∧ e.refutes check_0250b44c6cf1_5.conduct = .no) ∧
    (review check_0250b44c6cf1_5 e = absent check_0250b44c6cf1_5.mode ↔ eligible check_0250b44c6cf1_5 e ∧
      e.confirms check_0250b44c6cf1_5.conduct = .no ∧ e.refutes check_0250b44c6cf1_5.conduct = .yes) ∧
    (review check_0250b44c6cf1_5 e = .conflict ↔ eligible check_0250b44c6cf1_5 e ∧
      e.confirms check_0250b44c6cf1_5.conduct = .yes ∧ e.refutes check_0250b44c6cf1_5.conduct = .yes) :=
  outcomes check_0250b44c6cf1_5 e
example : tests check_0250b44c6cf1_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_0250b44c6cf1_60 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_0250b44c6cf1_60 (e : Evidence) :
    (review check_0250b44c6cf1_60 e = present check_0250b44c6cf1_60.mode ↔ eligible check_0250b44c6cf1_60 e ∧
      e.confirms check_0250b44c6cf1_60.conduct = .yes ∧ e.refutes check_0250b44c6cf1_60.conduct = .no) ∧
    (review check_0250b44c6cf1_60 e = absent check_0250b44c6cf1_60.mode ↔ eligible check_0250b44c6cf1_60 e ∧
      e.confirms check_0250b44c6cf1_60.conduct = .no ∧ e.refutes check_0250b44c6cf1_60.conduct = .yes) ∧
    (review check_0250b44c6cf1_60 e = .conflict ↔ eligible check_0250b44c6cf1_60 e ∧
      e.confirms check_0250b44c6cf1_60.conduct = .yes ∧ e.refutes check_0250b44c6cf1_60.conduct = .yes) :=
  outcomes check_0250b44c6cf1_60 e
example : tests check_0250b44c6cf1_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四条（节选）　市、旗县人民政府应当建立由政府及其相关部门负责人、专家学者和公众代表组成的城乡规划管理委员会，对城乡规划编制、修改和实施的重大事项进行审议。
应为事项正反记录核对
-/
def check_4e29d5ce8ad7_4 : Rule :=
  ⟨"市、旗县人民政府", .duty, "建立由政府及其相关部门负责人、专家学者和公众代表组成的城乡规划管理委员会，对城乡规划编制、修改和实施的重大事项进行审议"⟩
theorem rule_4e29d5ce8ad7_4 (e : Evidence) :
    (review check_4e29d5ce8ad7_4 e = present check_4e29d5ce8ad7_4.mode ↔ eligible check_4e29d5ce8ad7_4 e ∧
      e.confirms check_4e29d5ce8ad7_4.conduct = .yes ∧ e.refutes check_4e29d5ce8ad7_4.conduct = .no) ∧
    (review check_4e29d5ce8ad7_4 e = absent check_4e29d5ce8ad7_4.mode ↔ eligible check_4e29d5ce8ad7_4 e ∧
      e.confirms check_4e29d5ce8ad7_4.conduct = .no ∧ e.refutes check_4e29d5ce8ad7_4.conduct = .yes) ∧
    (review check_4e29d5ce8ad7_4 e = .conflict ↔ eligible check_4e29d5ce8ad7_4 e ∧
      e.confirms check_4e29d5ce8ad7_4.conduct = .yes ∧ e.refutes check_4e29d5ce8ad7_4.conduct = .yes) :=
  outcomes check_4e29d5ce8ad7_4 e
example : tests check_4e29d5ce8ad7_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第二十九条（节选）　需要分期建设项目的建设单位或者个人应当依法分期申请办理建设工程规划许可证或者乡村建设规划许可证。
应为事项正反记录核对
-/
def check_4e29d5ce8ad7_29 : Rule :=
  ⟨"需要分期建设项目的建设单位或者个人", .duty, "依法分期申请办理建设工程规划许可证或者乡村建设规划许可证"⟩
theorem rule_4e29d5ce8ad7_29 (e : Evidence) :
    (review check_4e29d5ce8ad7_29 e = present check_4e29d5ce8ad7_29.mode ↔ eligible check_4e29d5ce8ad7_29 e ∧
      e.confirms check_4e29d5ce8ad7_29.conduct = .yes ∧ e.refutes check_4e29d5ce8ad7_29.conduct = .no) ∧
    (review check_4e29d5ce8ad7_29 e = absent check_4e29d5ce8ad7_29.mode ↔ eligible check_4e29d5ce8ad7_29 e ∧
      e.confirms check_4e29d5ce8ad7_29.conduct = .no ∧ e.refutes check_4e29d5ce8ad7_29.conduct = .yes) ∧
    (review check_4e29d5ce8ad7_29 e = .conflict ↔ eligible check_4e29d5ce8ad7_29 e ∧
      e.confirms check_4e29d5ce8ad7_29.conduct = .yes ∧ e.refutes check_4e29d5ce8ad7_29.conduct = .yes) :=
  outcomes check_4e29d5ce8ad7_29 e
example : tests check_4e29d5ce8ad7_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第十五条（节选）　施工单位应当将建设单位、施工单位、监理单位负责人及电话，监督管理部门，举报电话，举报方式等信息张贴在施工围挡外围，随时接受社会监督。
应为事项正反记录核对
-/
def check_0caaa235db99_15 : Rule :=
  ⟨"施工单位", .duty, "将建设单位、施工单位、监理单位负责人及电话，监督管理部门，举报电话，举报方式等信息张贴在施工围挡外围，随时接受社会监督"⟩
theorem rule_0caaa235db99_15 (e : Evidence) :
    (review check_0caaa235db99_15 e = present check_0caaa235db99_15.mode ↔ eligible check_0caaa235db99_15 e ∧
      e.confirms check_0caaa235db99_15.conduct = .yes ∧ e.refutes check_0caaa235db99_15.conduct = .no) ∧
    (review check_0caaa235db99_15 e = absent check_0caaa235db99_15.mode ↔ eligible check_0caaa235db99_15 e ∧
      e.confirms check_0caaa235db99_15.conduct = .no ∧ e.refutes check_0caaa235db99_15.conduct = .yes) ∧
    (review check_0caaa235db99_15 e = .conflict ↔ eligible check_0caaa235db99_15 e ∧
      e.confirms check_0caaa235db99_15.conduct = .yes ∧ e.refutes check_0caaa235db99_15.conduct = .yes) :=
  outcomes check_0caaa235db99_15 e
example : tests check_0caaa235db99_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

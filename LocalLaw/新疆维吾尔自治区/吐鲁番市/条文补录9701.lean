import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第八条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行的一个月前，应当将开会日期和建议会议讨论的主要事项通知代表。
应为事项正反记录核对
-/
def check_e0cec71978f7_8 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议讨论的主要事项通知代表"⟩
theorem rule_e0cec71978f7_8 (e : Evidence) :
    (review check_e0cec71978f7_8 e = present check_e0cec71978f7_8.mode ↔ eligible check_e0cec71978f7_8 e ∧
      e.confirms check_e0cec71978f7_8.conduct = .yes ∧ e.refutes check_e0cec71978f7_8.conduct = .no) ∧
    (review check_e0cec71978f7_8 e = absent check_e0cec71978f7_8.mode ↔ eligible check_e0cec71978f7_8 e ∧
      e.confirms check_e0cec71978f7_8.conduct = .no ∧ e.refutes check_e0cec71978f7_8.conduct = .yes) ∧
    (review check_e0cec71978f7_8 e = .conflict ↔ eligible check_e0cec71978f7_8 e ∧
      e.confirms check_e0cec71978f7_8.conduct = .yes ∧ e.refutes check_e0cec71978f7_8.conduct = .yes) :=
  outcomes check_e0cec71978f7_8 e
example : tests check_e0cec71978f7_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6a70113aa015_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6a70113aa015_7 (e : Evidence) :
    (review check_6a70113aa015_7 e = present check_6a70113aa015_7.mode ↔ eligible check_6a70113aa015_7 e ∧
      e.confirms check_6a70113aa015_7.conduct = .yes ∧ e.refutes check_6a70113aa015_7.conduct = .no) ∧
    (review check_6a70113aa015_7 e = absent check_6a70113aa015_7.mode ↔ eligible check_6a70113aa015_7 e ∧
      e.confirms check_6a70113aa015_7.conduct = .no ∧ e.refutes check_6a70113aa015_7.conduct = .yes) ∧
    (review check_6a70113aa015_7 e = .conflict ↔ eligible check_6a70113aa015_7 e ∧
      e.confirms check_6a70113aa015_7.conduct = .yes ∧ e.refutes check_6a70113aa015_7.conduct = .yes) :=
  outcomes check_6a70113aa015_7 e
example : tests check_6a70113aa015_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第八条（节选）　地方立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局。
应为事项正反记录核对
-/
def check_6a70113aa015_8 : Rule :=
  ⟨"地方立法", .duty, "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_6a70113aa015_8 (e : Evidence) :
    (review check_6a70113aa015_8 e = present check_6a70113aa015_8.mode ↔ eligible check_6a70113aa015_8 e ∧
      e.confirms check_6a70113aa015_8.conduct = .yes ∧ e.refutes check_6a70113aa015_8.conduct = .no) ∧
    (review check_6a70113aa015_8 e = absent check_6a70113aa015_8.mode ↔ eligible check_6a70113aa015_8 e ∧
      e.confirms check_6a70113aa015_8.conduct = .no ∧ e.refutes check_6a70113aa015_8.conduct = .yes) ∧
    (review check_6a70113aa015_8 e = .conflict ↔ eligible check_6a70113aa015_8 e ∧
      e.confirms check_6a70113aa015_8.conduct = .yes ∧ e.refutes check_6a70113aa015_8.conduct = .yes) :=
  outcomes check_6a70113aa015_8 e
example : tests check_6a70113aa015_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第五条（节选）　广播、电视、互联网等媒体和通信运营企业，应当及时、准确、无偿向公众播发极端天气预警信号，确保百里风区公路沿线预警信息及时、准确传播和接收。
应为事项正反记录核对
-/
def check_7881e297d18d_5 : Rule :=
  ⟨"广播、电视、互联网等媒体和通信运营企业，", .duty, "及时、准确、无偿向公众播发极端天气预警信号，确保百里风区公路沿线预警信息及时、准确传播和接收"⟩
theorem rule_7881e297d18d_5 (e : Evidence) :
    (review check_7881e297d18d_5 e = present check_7881e297d18d_5.mode ↔ eligible check_7881e297d18d_5 e ∧
      e.confirms check_7881e297d18d_5.conduct = .yes ∧ e.refutes check_7881e297d18d_5.conduct = .no) ∧
    (review check_7881e297d18d_5 e = absent check_7881e297d18d_5.mode ↔ eligible check_7881e297d18d_5 e ∧
      e.confirms check_7881e297d18d_5.conduct = .no ∧ e.refutes check_7881e297d18d_5.conduct = .yes) ∧
    (review check_7881e297d18d_5 e = .conflict ↔ eligible check_7881e297d18d_5 e ∧
      e.confirms check_7881e297d18d_5.conduct = .yes ∧ e.refutes check_7881e297d18d_5.conduct = .yes) :=
  outcomes check_7881e297d18d_5 e
example : tests check_7881e297d18d_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

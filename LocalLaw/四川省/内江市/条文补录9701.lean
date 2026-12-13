import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第五条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_0ce8f41ab7e1_5 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_0ce8f41ab7e1_5 (e : Evidence) :
    (review check_0ce8f41ab7e1_5 e = present check_0ce8f41ab7e1_5.mode ↔ eligible check_0ce8f41ab7e1_5 e ∧
      e.confirms check_0ce8f41ab7e1_5.conduct = .yes ∧ e.refutes check_0ce8f41ab7e1_5.conduct = .no) ∧
    (review check_0ce8f41ab7e1_5 e = absent check_0ce8f41ab7e1_5.mode ↔ eligible check_0ce8f41ab7e1_5 e ∧
      e.confirms check_0ce8f41ab7e1_5.conduct = .no ∧ e.refutes check_0ce8f41ab7e1_5.conduct = .yes) ∧
    (review check_0ce8f41ab7e1_5 e = .conflict ↔ eligible check_0ce8f41ab7e1_5 e ∧
      e.confirms check_0ce8f41ab7e1_5.conduct = .yes ∧ e.refutes check_0ce8f41ab7e1_5.conduct = .yes) :=
  outcomes check_0ce8f41ab7e1_5 e
example : tests check_0ce8f41ab7e1_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第三十八条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_0ce8f41ab7e1_38 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_0ce8f41ab7e1_38 (e : Evidence) :
    (review check_0ce8f41ab7e1_38 e = present check_0ce8f41ab7e1_38.mode ↔ eligible check_0ce8f41ab7e1_38 e ∧
      e.confirms check_0ce8f41ab7e1_38.conduct = .yes ∧ e.refutes check_0ce8f41ab7e1_38.conduct = .no) ∧
    (review check_0ce8f41ab7e1_38 e = absent check_0ce8f41ab7e1_38.mode ↔ eligible check_0ce8f41ab7e1_38 e ∧
      e.confirms check_0ce8f41ab7e1_38.conduct = .no ∧ e.refutes check_0ce8f41ab7e1_38.conduct = .yes) ∧
    (review check_0ce8f41ab7e1_38 e = .conflict ↔ eligible check_0ce8f41ab7e1_38 e ∧
      e.confirms check_0ce8f41ab7e1_38.conduct = .yes ∧ e.refutes check_0ce8f41ab7e1_38.conduct = .yes) :=
  outcomes check_0ce8f41ab7e1_38 e
example : tests check_0ce8f41ab7e1_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十三条（节选）　海绵城市设施应当与主体工程同时规划、同时设计、同时建设、同时竣工验收和同时投入使用。
应为事项正反记录核对
-/
def check_d9e259300634_13 : Rule :=
  ⟨"海绵城市设施", .duty, "与主体工程同时规划、同时设计、同时建设、同时竣工验收和同时投入使用"⟩
theorem rule_d9e259300634_13 (e : Evidence) :
    (review check_d9e259300634_13 e = present check_d9e259300634_13.mode ↔ eligible check_d9e259300634_13 e ∧
      e.confirms check_d9e259300634_13.conduct = .yes ∧ e.refutes check_d9e259300634_13.conduct = .no) ∧
    (review check_d9e259300634_13 e = absent check_d9e259300634_13.mode ↔ eligible check_d9e259300634_13 e ∧
      e.confirms check_d9e259300634_13.conduct = .no ∧ e.refutes check_d9e259300634_13.conduct = .yes) ∧
    (review check_d9e259300634_13 e = .conflict ↔ eligible check_d9e259300634_13 e ∧
      e.confirms check_d9e259300634_13.conduct = .yes ∧ e.refutes check_d9e259300634_13.conduct = .yes) :=
  outcomes check_d9e259300634_13 e
example : tests check_d9e259300634_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

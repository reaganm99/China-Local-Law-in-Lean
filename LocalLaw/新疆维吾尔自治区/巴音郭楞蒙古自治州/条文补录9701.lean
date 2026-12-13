import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第六条（节选）　自治州立法应当以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_995ca5643240_6 : Rule :=
  ⟨"自治州立法", .duty, "以铸牢中华民族共同体意识为主线，倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，推动社会主义精神文明建设"⟩
theorem rule_995ca5643240_6 (e : Evidence) :
    (review check_995ca5643240_6 e = present check_995ca5643240_6.mode ↔ eligible check_995ca5643240_6 e ∧
      e.confirms check_995ca5643240_6.conduct = .yes ∧ e.refutes check_995ca5643240_6.conduct = .no) ∧
    (review check_995ca5643240_6 e = absent check_995ca5643240_6.mode ↔ eligible check_995ca5643240_6 e ∧
      e.confirms check_995ca5643240_6.conduct = .no ∧ e.refutes check_995ca5643240_6.conduct = .yes) ∧
    (review check_995ca5643240_6 e = .conflict ↔ eligible check_995ca5643240_6 e ∧
      e.confirms check_995ca5643240_6.conduct = .yes ∧ e.refutes check_995ca5643240_6.conduct = .yes) :=
  outcomes check_995ca5643240_6 e
example : tests check_995ca5643240_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十三条（节选）　常务委员会会议审议法规案时，经主任会议决定，公民可以到会旁听。
可选事项正反记录核对
-/
def check_995ca5643240_43 : Rule :=
  ⟨"常务委员会会议审议法规案时，经主任会议决定，公民", .choice, "到会旁听"⟩
theorem rule_995ca5643240_43 (e : Evidence) :
    (review check_995ca5643240_43 e = present check_995ca5643240_43.mode ↔ eligible check_995ca5643240_43 e ∧
      e.confirms check_995ca5643240_43.conduct = .yes ∧ e.refutes check_995ca5643240_43.conduct = .no) ∧
    (review check_995ca5643240_43 e = absent check_995ca5643240_43.mode ↔ eligible check_995ca5643240_43 e ∧
      e.confirms check_995ca5643240_43.conduct = .no ∧ e.refutes check_995ca5643240_43.conduct = .yes) ∧
    (review check_995ca5643240_43 e = .conflict ↔ eligible check_995ca5643240_43 e ∧
      e.confirms check_995ca5643240_43.conduct = .yes ∧ e.refutes check_995ca5643240_43.conduct = .yes) :=
  outcomes check_995ca5643240_43 e
example : tests check_995ca5643240_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第四十九条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构可以将法规草案提前报送自治区人民代表大会常务委员会有关工作机构征求意见。
可选事项正反记录核对
-/
def check_995ca5643240_49 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .choice, "将法规草案提前报送自治区人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_995ca5643240_49 (e : Evidence) :
    (review check_995ca5643240_49 e = present check_995ca5643240_49.mode ↔ eligible check_995ca5643240_49 e ∧
      e.confirms check_995ca5643240_49.conduct = .yes ∧ e.refutes check_995ca5643240_49.conduct = .no) ∧
    (review check_995ca5643240_49 e = absent check_995ca5643240_49.mode ↔ eligible check_995ca5643240_49 e ∧
      e.confirms check_995ca5643240_49.conduct = .no ∧ e.refutes check_995ca5643240_49.conduct = .yes) ∧
    (review check_995ca5643240_49 e = .conflict ↔ eligible check_995ca5643240_49 e ∧
      e.confirms check_995ca5643240_49.conduct = .yes ∧ e.refutes check_995ca5643240_49.conduct = .yes) :=
  outcomes check_995ca5643240_49 e
example : tests check_995ca5643240_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第八条（节选）　自治州人民代表大会常务委员会在自治州人民代表大会会议举行的一个月前，应当将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表。
应为事项正反记录核对
-/
def check_ff1f610a09ca_8 : Rule :=
  ⟨"自治州人民代表大会常务委员会在自治州人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案发给代表"⟩
theorem rule_ff1f610a09ca_8 (e : Evidence) :
    (review check_ff1f610a09ca_8 e = present check_ff1f610a09ca_8.mode ↔ eligible check_ff1f610a09ca_8 e ∧
      e.confirms check_ff1f610a09ca_8.conduct = .yes ∧ e.refutes check_ff1f610a09ca_8.conduct = .no) ∧
    (review check_ff1f610a09ca_8 e = absent check_ff1f610a09ca_8.mode ↔ eligible check_ff1f610a09ca_8 e ∧
      e.confirms check_ff1f610a09ca_8.conduct = .no ∧ e.refutes check_ff1f610a09ca_8.conduct = .yes) ∧
    (review check_ff1f610a09ca_8 e = .conflict ↔ eligible check_ff1f610a09ca_8 e ∧
      e.confirms check_ff1f610a09ca_8.conduct = .yes ∧ e.refutes check_ff1f610a09ca_8.conduct = .yes) :=
  outcomes check_ff1f610a09ca_8 e
example : tests check_ff1f610a09ca_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

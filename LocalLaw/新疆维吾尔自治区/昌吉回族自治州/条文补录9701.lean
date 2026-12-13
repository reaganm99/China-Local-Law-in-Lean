import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五条（节选）　自治州立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_5618bb46c001_5 : Rule :=
  ⟨"自治州立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_5618bb46c001_5 (e : Evidence) :
    (review check_5618bb46c001_5 e = present check_5618bb46c001_5.mode ↔ eligible check_5618bb46c001_5 e ∧
      e.confirms check_5618bb46c001_5.conduct = .yes ∧ e.refutes check_5618bb46c001_5.conduct = .no) ∧
    (review check_5618bb46c001_5 e = absent check_5618bb46c001_5.mode ↔ eligible check_5618bb46c001_5 e ∧
      e.confirms check_5618bb46c001_5.conduct = .no ∧ e.refutes check_5618bb46c001_5.conduct = .yes) ∧
    (review check_5618bb46c001_5 e = .conflict ↔ eligible check_5618bb46c001_5 e ∧
      e.confirms check_5618bb46c001_5.conduct = .yes ∧ e.refutes check_5618bb46c001_5.conduct = .yes) :=
  outcomes check_5618bb46c001_5 e
example : tests check_5618bb46c001_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第三十八条（节选）　常务委员会会议审议法规案时，经主任会议决定，公民可以到会旁听。
可选事项正反记录核对
-/
def check_5618bb46c001_38 : Rule :=
  ⟨"常务委员会会议审议法规案时，经主任会议决定，公民", .choice, "到会旁听"⟩
theorem rule_5618bb46c001_38 (e : Evidence) :
    (review check_5618bb46c001_38 e = present check_5618bb46c001_38.mode ↔ eligible check_5618bb46c001_38 e ∧
      e.confirms check_5618bb46c001_38.conduct = .yes ∧ e.refutes check_5618bb46c001_38.conduct = .no) ∧
    (review check_5618bb46c001_38 e = absent check_5618bb46c001_38.mode ↔ eligible check_5618bb46c001_38 e ∧
      e.confirms check_5618bb46c001_38.conduct = .no ∧ e.refutes check_5618bb46c001_38.conduct = .yes) ∧
    (review check_5618bb46c001_38 e = .conflict ↔ eligible check_5618bb46c001_38 e ∧
      e.confirms check_5618bb46c001_38.conduct = .yes ∧ e.refutes check_5618bb46c001_38.conduct = .yes) :=
  outcomes check_5618bb46c001_38 e
example : tests check_5618bb46c001_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十八条（节选）　自治州人民代表大会会议应当运用现代化信息技术推进会议文件资料电子化。
应为事项正反记录核对
-/
def check_6c7a4130b23d_28 : Rule :=
  ⟨"自治州人民代表大会会议", .duty, "运用现代化信息技术推进会议文件资料电子化"⟩
theorem rule_6c7a4130b23d_28 (e : Evidence) :
    (review check_6c7a4130b23d_28 e = present check_6c7a4130b23d_28.mode ↔ eligible check_6c7a4130b23d_28 e ∧
      e.confirms check_6c7a4130b23d_28.conduct = .yes ∧ e.refutes check_6c7a4130b23d_28.conduct = .no) ∧
    (review check_6c7a4130b23d_28 e = absent check_6c7a4130b23d_28.mode ↔ eligible check_6c7a4130b23d_28 e ∧
      e.confirms check_6c7a4130b23d_28.conduct = .no ∧ e.refutes check_6c7a4130b23d_28.conduct = .yes) ∧
    (review check_6c7a4130b23d_28 e = .conflict ↔ eligible check_6c7a4130b23d_28 e ∧
      e.confirms check_6c7a4130b23d_28.conduct = .yes ∧ e.refutes check_6c7a4130b23d_28.conduct = .yes) :=
  outcomes check_6c7a4130b23d_28 e
example : tests check_6c7a4130b23d_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十二条（节选）　必要时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院应当向会议提出有关的专题报告。
应为事项正反记录核对
-/
def check_6c7a4130b23d_42 : Rule :=
  ⟨"必要时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院", .duty, "向会议提出有关的专题报告"⟩
theorem rule_6c7a4130b23d_42 (e : Evidence) :
    (review check_6c7a4130b23d_42 e = present check_6c7a4130b23d_42.mode ↔ eligible check_6c7a4130b23d_42 e ∧
      e.confirms check_6c7a4130b23d_42.conduct = .yes ∧ e.refutes check_6c7a4130b23d_42.conduct = .no) ∧
    (review check_6c7a4130b23d_42 e = absent check_6c7a4130b23d_42.mode ↔ eligible check_6c7a4130b23d_42 e ∧
      e.confirms check_6c7a4130b23d_42.conduct = .no ∧ e.refutes check_6c7a4130b23d_42.conduct = .yes) ∧
    (review check_6c7a4130b23d_42 e = .conflict ↔ eligible check_6c7a4130b23d_42 e ∧
      e.confirms check_6c7a4130b23d_42.conduct = .yes ∧ e.refutes check_6c7a4130b23d_42.conduct = .yes) :=
  outcomes check_6c7a4130b23d_42 e
example : tests check_6c7a4130b23d_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

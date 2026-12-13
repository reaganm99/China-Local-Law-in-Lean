import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_d623301e6458_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障"⟩
theorem rule_d623301e6458_4 (e : Evidence) :
    (review check_d623301e6458_4 e = present check_d623301e6458_4.mode ↔ eligible check_d623301e6458_4 e ∧
      e.confirms check_d623301e6458_4.conduct = .yes ∧ e.refutes check_d623301e6458_4.conduct = .no) ∧
    (review check_d623301e6458_4 e = absent check_d623301e6458_4.mode ↔ eligible check_d623301e6458_4 e ∧
      e.confirms check_d623301e6458_4.conduct = .no ∧ e.refutes check_d623301e6458_4.conduct = .yes) ∧
    (review check_d623301e6458_4 e = .conflict ↔ eligible check_d623301e6458_4 e ∧
      e.confirms check_d623301e6458_4.conduct = .yes ∧ e.refutes check_d623301e6458_4.conduct = .yes) :=
  outcomes check_d623301e6458_4 e
example : tests check_d623301e6458_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七条（节选）　地方立法应当从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_d623301e6458_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_d623301e6458_7 (e : Evidence) :
    (review check_d623301e6458_7 e = present check_d623301e6458_7.mode ↔ eligible check_d623301e6458_7 e ∧
      e.confirms check_d623301e6458_7.conduct = .yes ∧ e.refutes check_d623301e6458_7.conduct = .no) ∧
    (review check_d623301e6458_7 e = absent check_d623301e6458_7.mode ↔ eligible check_d623301e6458_7 e ∧
      e.confirms check_d623301e6458_7.conduct = .no ∧ e.refutes check_d623301e6458_7.conduct = .yes) ∧
    (review check_d623301e6458_7 e = .conflict ↔ eligible check_d623301e6458_7 e ∧
      e.confirms check_d623301e6458_7.conduct = .yes ∧ e.refutes check_d623301e6458_7.conduct = .yes) :=
  outcomes check_d623301e6458_7 e
example : tests check_d623301e6458_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_d623301e6458_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_d623301e6458_8 (e : Evidence) :
    (review check_d623301e6458_8 e = present check_d623301e6458_8.mode ↔ eligible check_d623301e6458_8 e ∧
      e.confirms check_d623301e6458_8.conduct = .yes ∧ e.refutes check_d623301e6458_8.conduct = .no) ∧
    (review check_d623301e6458_8 e = absent check_d623301e6458_8.mode ↔ eligible check_d623301e6458_8 e ∧
      e.confirms check_d623301e6458_8.conduct = .no ∧ e.refutes check_d623301e6458_8.conduct = .yes) ∧
    (review check_d623301e6458_8 e = .conflict ↔ eligible check_d623301e6458_8 e ∧
      e.confirms check_d623301e6458_8.conduct = .yes ∧ e.refutes check_d623301e6458_8.conduct = .yes) :=
  outcomes check_d623301e6458_8 e
example : tests check_d623301e6458_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十三条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_d623301e6458_73 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_d623301e6458_73 (e : Evidence) :
    (review check_d623301e6458_73 e = present check_d623301e6458_73.mode ↔ eligible check_d623301e6458_73 e ∧
      e.confirms check_d623301e6458_73.conduct = .yes ∧ e.refutes check_d623301e6458_73.conduct = .no) ∧
    (review check_d623301e6458_73 e = absent check_d623301e6458_73.mode ↔ eligible check_d623301e6458_73 e ∧
      e.confirms check_d623301e6458_73.conduct = .no ∧ e.refutes check_d623301e6458_73.conduct = .yes) ∧
    (review check_d623301e6458_73 e = .conflict ↔ eligible check_d623301e6458_73 e ∧
      e.confirms check_d623301e6458_73.conduct = .yes ∧ e.refutes check_d623301e6458_73.conduct = .yes) :=
  outcomes check_d623301e6458_73 e
example : tests check_d623301e6458_73 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第二十四条（节选）　城市绿化管理责任人应当根据树木生长情况兼顾安全、采光、通风、通行等问题进行常规修剪。
应为事项正反记录核对
-/
def check_3394170469fc_24 : Rule :=
  ⟨"城市绿化管理责任人", .duty, "根据树木生长情况兼顾安全、采光、通风、通行等问题进行常规修剪"⟩
theorem rule_3394170469fc_24 (e : Evidence) :
    (review check_3394170469fc_24 e = present check_3394170469fc_24.mode ↔ eligible check_3394170469fc_24 e ∧
      e.confirms check_3394170469fc_24.conduct = .yes ∧ e.refutes check_3394170469fc_24.conduct = .no) ∧
    (review check_3394170469fc_24 e = absent check_3394170469fc_24.mode ↔ eligible check_3394170469fc_24 e ∧
      e.confirms check_3394170469fc_24.conduct = .no ∧ e.refutes check_3394170469fc_24.conduct = .yes) ∧
    (review check_3394170469fc_24 e = .conflict ↔ eligible check_3394170469fc_24 e ∧
      e.confirms check_3394170469fc_24.conduct = .yes ∧ e.refutes check_3394170469fc_24.conduct = .yes) :=
  outcomes check_3394170469fc_24 e
example : tests check_3394170469fc_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第十六条（节选）　产生煤矸石的单位委托他人运输、利用、处置煤矸石的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求。
应为事项正反记录核对
-/
def check_2a112754cd8e_16 : Rule :=
  ⟨"产生煤矸石的单位委托他人运输、利用、处置煤矸石的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求"⟩
theorem rule_2a112754cd8e_16 (e : Evidence) :
    (review check_2a112754cd8e_16 e = present check_2a112754cd8e_16.mode ↔ eligible check_2a112754cd8e_16 e ∧
      e.confirms check_2a112754cd8e_16.conduct = .yes ∧ e.refutes check_2a112754cd8e_16.conduct = .no) ∧
    (review check_2a112754cd8e_16 e = absent check_2a112754cd8e_16.mode ↔ eligible check_2a112754cd8e_16 e ∧
      e.confirms check_2a112754cd8e_16.conduct = .no ∧ e.refutes check_2a112754cd8e_16.conduct = .yes) ∧
    (review check_2a112754cd8e_16 e = .conflict ↔ eligible check_2a112754cd8e_16 e ∧
      e.confirms check_2a112754cd8e_16.conduct = .yes ∧ e.refutes check_2a112754cd8e_16.conduct = .yes) :=
  outcomes check_2a112754cd8e_16 e
example : tests check_2a112754cd8e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

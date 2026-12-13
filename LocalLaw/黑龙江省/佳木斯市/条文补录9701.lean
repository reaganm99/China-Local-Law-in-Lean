import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_90be3d8a3bbb_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障"⟩
theorem rule_90be3d8a3bbb_4 (e : Evidence) :
    (review check_90be3d8a3bbb_4 e = present check_90be3d8a3bbb_4.mode ↔ eligible check_90be3d8a3bbb_4 e ∧
      e.confirms check_90be3d8a3bbb_4.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_4.conduct = .no) ∧
    (review check_90be3d8a3bbb_4 e = absent check_90be3d8a3bbb_4.mode ↔ eligible check_90be3d8a3bbb_4 e ∧
      e.confirms check_90be3d8a3bbb_4.conduct = .no ∧ e.refutes check_90be3d8a3bbb_4.conduct = .yes) ∧
    (review check_90be3d8a3bbb_4 e = .conflict ↔ eligible check_90be3d8a3bbb_4 e ∧
      e.confirms check_90be3d8a3bbb_4.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_4.conduct = .yes) :=
  outcomes check_90be3d8a3bbb_4 e
example : tests check_90be3d8a3bbb_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第七条（节选）　地方立法应当从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_90be3d8a3bbb_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_90be3d8a3bbb_7 (e : Evidence) :
    (review check_90be3d8a3bbb_7 e = present check_90be3d8a3bbb_7.mode ↔ eligible check_90be3d8a3bbb_7 e ∧
      e.confirms check_90be3d8a3bbb_7.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_7.conduct = .no) ∧
    (review check_90be3d8a3bbb_7 e = absent check_90be3d8a3bbb_7.mode ↔ eligible check_90be3d8a3bbb_7 e ∧
      e.confirms check_90be3d8a3bbb_7.conduct = .no ∧ e.refutes check_90be3d8a3bbb_7.conduct = .yes) ∧
    (review check_90be3d8a3bbb_7 e = .conflict ↔ eligible check_90be3d8a3bbb_7 e ∧
      e.confirms check_90be3d8a3bbb_7.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_7.conduct = .yes) :=
  outcomes check_90be3d8a3bbb_7 e
example : tests check_90be3d8a3bbb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_90be3d8a3bbb_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_90be3d8a3bbb_8 (e : Evidence) :
    (review check_90be3d8a3bbb_8 e = present check_90be3d8a3bbb_8.mode ↔ eligible check_90be3d8a3bbb_8 e ∧
      e.confirms check_90be3d8a3bbb_8.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_8.conduct = .no) ∧
    (review check_90be3d8a3bbb_8 e = absent check_90be3d8a3bbb_8.mode ↔ eligible check_90be3d8a3bbb_8 e ∧
      e.confirms check_90be3d8a3bbb_8.conduct = .no ∧ e.refutes check_90be3d8a3bbb_8.conduct = .yes) ∧
    (review check_90be3d8a3bbb_8 e = .conflict ↔ eligible check_90be3d8a3bbb_8 e ∧
      e.confirms check_90be3d8a3bbb_8.conduct = .yes ∧ e.refutes check_90be3d8a3bbb_8.conduct = .yes) :=
  outcomes check_90be3d8a3bbb_8 e
example : tests check_90be3d8a3bbb_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_a34a827487c2_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_a34a827487c2_7 (e : Evidence) :
    (review check_a34a827487c2_7 e = present check_a34a827487c2_7.mode ↔ eligible check_a34a827487c2_7 e ∧
      e.confirms check_a34a827487c2_7.conduct = .yes ∧ e.refutes check_a34a827487c2_7.conduct = .no) ∧
    (review check_a34a827487c2_7 e = absent check_a34a827487c2_7.mode ↔ eligible check_a34a827487c2_7 e ∧
      e.confirms check_a34a827487c2_7.conduct = .no ∧ e.refutes check_a34a827487c2_7.conduct = .yes) ∧
    (review check_a34a827487c2_7 e = .conflict ↔ eligible check_a34a827487c2_7 e ∧
      e.confirms check_a34a827487c2_7.conduct = .yes ∧ e.refutes check_a34a827487c2_7.conduct = .yes) :=
  outcomes check_a34a827487c2_7 e
example : tests check_a34a827487c2_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第八条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_a34a827487c2_8 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_a34a827487c2_8 (e : Evidence) :
    (review check_a34a827487c2_8 e = present check_a34a827487c2_8.mode ↔ eligible check_a34a827487c2_8 e ∧
      e.confirms check_a34a827487c2_8.conduct = .yes ∧ e.refutes check_a34a827487c2_8.conduct = .no) ∧
    (review check_a34a827487c2_8 e = absent check_a34a827487c2_8.mode ↔ eligible check_a34a827487c2_8 e ∧
      e.confirms check_a34a827487c2_8.conduct = .no ∧ e.refutes check_a34a827487c2_8.conduct = .yes) ∧
    (review check_a34a827487c2_8 e = .conflict ↔ eligible check_a34a827487c2_8 e ∧
      e.confirms check_a34a827487c2_8.conduct = .yes ∧ e.refutes check_a34a827487c2_8.conduct = .yes) :=
  outcomes check_a34a827487c2_8 e
example : tests check_a34a827487c2_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十条（节选）　立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
应为事项正反记录核对
-/
def check_a34a827487c2_10 : Rule :=
  ⟨"立法", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_a34a827487c2_10 (e : Evidence) :
    (review check_a34a827487c2_10 e = present check_a34a827487c2_10.mode ↔ eligible check_a34a827487c2_10 e ∧
      e.confirms check_a34a827487c2_10.conduct = .yes ∧ e.refutes check_a34a827487c2_10.conduct = .no) ∧
    (review check_a34a827487c2_10 e = absent check_a34a827487c2_10.mode ↔ eligible check_a34a827487c2_10 e ∧
      e.confirms check_a34a827487c2_10.conduct = .no ∧ e.refutes check_a34a827487c2_10.conduct = .yes) ∧
    (review check_a34a827487c2_10 e = .conflict ↔ eligible check_a34a827487c2_10 e ∧
      e.confirms check_a34a827487c2_10.conduct = .yes ∧ e.refutes check_a34a827487c2_10.conduct = .yes) :=
  outcomes check_a34a827487c2_10 e
example : tests check_a34a827487c2_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第四十一条（节选）　常务委员会审议法规案时，应当邀请有关的市人民代表大会代表列席会议。
应为事项正反记录核对
-/
def check_a34a827487c2_41 : Rule :=
  ⟨"常务委员会审议法规案时，", .duty, "邀请有关的市人民代表大会代表列席会议"⟩
theorem rule_a34a827487c2_41 (e : Evidence) :
    (review check_a34a827487c2_41 e = present check_a34a827487c2_41.mode ↔ eligible check_a34a827487c2_41 e ∧
      e.confirms check_a34a827487c2_41.conduct = .yes ∧ e.refutes check_a34a827487c2_41.conduct = .no) ∧
    (review check_a34a827487c2_41 e = absent check_a34a827487c2_41.mode ↔ eligible check_a34a827487c2_41 e ∧
      e.confirms check_a34a827487c2_41.conduct = .no ∧ e.refutes check_a34a827487c2_41.conduct = .yes) ∧
    (review check_a34a827487c2_41 e = .conflict ↔ eligible check_a34a827487c2_41 e ∧
      e.confirms check_a34a827487c2_41.conduct = .yes ∧ e.refutes check_a34a827487c2_41.conduct = .yes) :=
  outcomes check_a34a827487c2_41 e
example : tests check_a34a827487c2_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

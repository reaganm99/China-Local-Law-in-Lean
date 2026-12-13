import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第二十二条（节选）　代表大会会议应当推广和运用信息技术，提高会议的信息化水平，为代表履职提供便利和服务。
应为事项正反记录核对
-/
def check_7984eee300de_22 : Rule :=
  ⟨"代表大会会议", .duty, "推广和运用信息技术，提高会议的信息化水平，为代表履职提供便利和服务"⟩
theorem rule_7984eee300de_22 (e : Evidence) :
    (review check_7984eee300de_22 e = present check_7984eee300de_22.mode ↔ eligible check_7984eee300de_22 e ∧
      e.confirms check_7984eee300de_22.conduct = .yes ∧ e.refutes check_7984eee300de_22.conduct = .no) ∧
    (review check_7984eee300de_22 e = absent check_7984eee300de_22.mode ↔ eligible check_7984eee300de_22 e ∧
      e.confirms check_7984eee300de_22.conduct = .no ∧ e.refutes check_7984eee300de_22.conduct = .yes) ∧
    (review check_7984eee300de_22 e = .conflict ↔ eligible check_7984eee300de_22 e ∧
      e.confirms check_7984eee300de_22.conduct = .yes ∧ e.refutes check_7984eee300de_22.conduct = .yes) :=
  outcomes check_7984eee300de_22 e
example : tests check_7984eee300de_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第七条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
应为事项正反记录核对
-/
def check_d7404f1a78c8_7 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，遵循和把握客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_d7404f1a78c8_7 (e : Evidence) :
    (review check_d7404f1a78c8_7 e = present check_d7404f1a78c8_7.mode ↔ eligible check_d7404f1a78c8_7 e ∧
      e.confirms check_d7404f1a78c8_7.conduct = .yes ∧ e.refutes check_d7404f1a78c8_7.conduct = .no) ∧
    (review check_d7404f1a78c8_7 e = absent check_d7404f1a78c8_7.mode ↔ eligible check_d7404f1a78c8_7 e ∧
      e.confirms check_d7404f1a78c8_7.conduct = .no ∧ e.refutes check_d7404f1a78c8_7.conduct = .yes) ∧
    (review check_d7404f1a78c8_7 e = .conflict ↔ eligible check_d7404f1a78c8_7 e ∧
      e.confirms check_d7404f1a78c8_7.conduct = .yes ∧ e.refutes check_d7404f1a78c8_7.conduct = .yes) :=
  outcomes check_d7404f1a78c8_7 e
example : tests check_d7404f1a78c8_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

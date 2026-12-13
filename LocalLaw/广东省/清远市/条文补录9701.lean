import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任。
应为事项正反记录核对
-/
def check_90a8829823c6_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任"⟩
theorem rule_90a8829823c6_6 (e : Evidence) :
    (review check_90a8829823c6_6 e = present check_90a8829823c6_6.mode ↔ eligible check_90a8829823c6_6 e ∧
      e.confirms check_90a8829823c6_6.conduct = .yes ∧ e.refutes check_90a8829823c6_6.conduct = .no) ∧
    (review check_90a8829823c6_6 e = absent check_90a8829823c6_6.mode ↔ eligible check_90a8829823c6_6 e ∧
      e.confirms check_90a8829823c6_6.conduct = .no ∧ e.refutes check_90a8829823c6_6.conduct = .yes) ∧
    (review check_90a8829823c6_6 e = .conflict ↔ eligible check_90a8829823c6_6 e ∧
      e.confirms check_90a8829823c6_6.conduct = .yes ∧ e.refutes check_90a8829823c6_6.conduct = .yes) :=
  outcomes check_90a8829823c6_6 e
example : tests check_90a8829823c6_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七条（节选）　地方立法应当丰富立法形式，增强立法的针对性、适用性、可操作性。
应为事项正反记录核对
-/
def check_90a8829823c6_7 : Rule :=
  ⟨"地方立法", .duty, "丰富立法形式，增强立法的针对性、适用性、可操作性"⟩
theorem rule_90a8829823c6_7 (e : Evidence) :
    (review check_90a8829823c6_7 e = present check_90a8829823c6_7.mode ↔ eligible check_90a8829823c6_7 e ∧
      e.confirms check_90a8829823c6_7.conduct = .yes ∧ e.refutes check_90a8829823c6_7.conduct = .no) ∧
    (review check_90a8829823c6_7 e = absent check_90a8829823c6_7.mode ↔ eligible check_90a8829823c6_7 e ∧
      e.confirms check_90a8829823c6_7.conduct = .no ∧ e.refutes check_90a8829823c6_7.conduct = .yes) ∧
    (review check_90a8829823c6_7 e = .conflict ↔ eligible check_90a8829823c6_7 e ∧
      e.confirms check_90a8829823c6_7.conduct = .yes ∧ e.refutes check_90a8829823c6_7.conduct = .yes) :=
  outcomes check_90a8829823c6_7 e
example : tests check_90a8829823c6_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_90a8829823c6_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_90a8829823c6_8 (e : Evidence) :
    (review check_90a8829823c6_8 e = present check_90a8829823c6_8.mode ↔ eligible check_90a8829823c6_8 e ∧
      e.confirms check_90a8829823c6_8.conduct = .yes ∧ e.refutes check_90a8829823c6_8.conduct = .no) ∧
    (review check_90a8829823c6_8 e = absent check_90a8829823c6_8.mode ↔ eligible check_90a8829823c6_8 e ∧
      e.confirms check_90a8829823c6_8.conduct = .no ∧ e.refutes check_90a8829823c6_8.conduct = .yes) ∧
    (review check_90a8829823c6_8 e = .conflict ↔ eligible check_90a8829823c6_8 e ∧
      e.confirms check_90a8829823c6_8.conduct = .yes ∧ e.refutes check_90a8829823c6_8.conduct = .yes) :=
  outcomes check_90a8829823c6_8 e
example : tests check_90a8829823c6_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第七条（节选）　编制村庄规划应当坚持集约、节约用地和多规合一原则，落实乡镇国土空间规划要求，注重保护历史文化和改善生态环境，体现本土特色。
应为事项正反记录核对
-/
def check_410b59294965_7 : Rule :=
  ⟨"编制村庄规划", .duty, "坚持集约、节约用地和多规合一原则，落实乡镇国土空间规划要求，注重保护历史文化和改善生态环境，体现本土特色"⟩
theorem rule_410b59294965_7 (e : Evidence) :
    (review check_410b59294965_7 e = present check_410b59294965_7.mode ↔ eligible check_410b59294965_7 e ∧
      e.confirms check_410b59294965_7.conduct = .yes ∧ e.refutes check_410b59294965_7.conduct = .no) ∧
    (review check_410b59294965_7 e = absent check_410b59294965_7.mode ↔ eligible check_410b59294965_7 e ∧
      e.confirms check_410b59294965_7.conduct = .no ∧ e.refutes check_410b59294965_7.conduct = .yes) ∧
    (review check_410b59294965_7 e = .conflict ↔ eligible check_410b59294965_7 e ∧
      e.confirms check_410b59294965_7.conduct = .yes ∧ e.refutes check_410b59294965_7.conduct = .yes) :=
  outcomes check_410b59294965_7 e
example : tests check_410b59294965_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

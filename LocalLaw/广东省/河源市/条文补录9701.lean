import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第六条（节选）　地方立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任。
应为事项正反记录核对
-/
def check_e7f25b64f67b_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利和义务、地方国家机关的权力和责任"⟩
theorem rule_e7f25b64f67b_6 (e : Evidence) :
    (review check_e7f25b64f67b_6 e = present check_e7f25b64f67b_6.mode ↔ eligible check_e7f25b64f67b_6 e ∧
      e.confirms check_e7f25b64f67b_6.conduct = .yes ∧ e.refutes check_e7f25b64f67b_6.conduct = .no) ∧
    (review check_e7f25b64f67b_6 e = absent check_e7f25b64f67b_6.mode ↔ eligible check_e7f25b64f67b_6 e ∧
      e.confirms check_e7f25b64f67b_6.conduct = .no ∧ e.refutes check_e7f25b64f67b_6.conduct = .yes) ∧
    (review check_e7f25b64f67b_6 e = .conflict ↔ eligible check_e7f25b64f67b_6 e ∧
      e.confirms check_e7f25b64f67b_6.conduct = .yes ∧ e.refutes check_e7f25b64f67b_6.conduct = .yes) :=
  outcomes check_e7f25b64f67b_6 e
example : tests check_e7f25b64f67b_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_e7f25b64f67b_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_e7f25b64f67b_7 (e : Evidence) :
    (review check_e7f25b64f67b_7 e = present check_e7f25b64f67b_7.mode ↔ eligible check_e7f25b64f67b_7 e ∧
      e.confirms check_e7f25b64f67b_7.conduct = .yes ∧ e.refutes check_e7f25b64f67b_7.conduct = .no) ∧
    (review check_e7f25b64f67b_7 e = absent check_e7f25b64f67b_7.mode ↔ eligible check_e7f25b64f67b_7 e ∧
      e.confirms check_e7f25b64f67b_7.conduct = .no ∧ e.refutes check_e7f25b64f67b_7.conduct = .yes) ∧
    (review check_e7f25b64f67b_7 e = .conflict ↔ eligible check_e7f25b64f67b_7 e ∧
      e.confirms check_e7f25b64f67b_7.conduct = .yes ∧ e.refutes check_e7f25b64f67b_7.conduct = .yes) :=
  outcomes check_e7f25b64f67b_7 e
example : tests check_e7f25b64f67b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文节选
第三十五条（节选）　教育行政主管部门、各级各类教育机构应当利用革命旧址开展爱国主义教育，有计划地将红色文化融入教育教学的各环节，组织以爱国主义教育为主题的社会实践活动。
应为事项正反记录核对
-/
def check_3639ae57cd04_35 : Rule :=
  ⟨"教育行政主管部门、各级各类教育机构", .duty, "利用革命旧址开展爱国主义教育，有计划地将红色文化融入教育教学的各环节，组织以爱国主义教育为主题的社会实践活动"⟩
theorem rule_3639ae57cd04_35 (e : Evidence) :
    (review check_3639ae57cd04_35 e = present check_3639ae57cd04_35.mode ↔ eligible check_3639ae57cd04_35 e ∧
      e.confirms check_3639ae57cd04_35.conduct = .yes ∧ e.refutes check_3639ae57cd04_35.conduct = .no) ∧
    (review check_3639ae57cd04_35 e = absent check_3639ae57cd04_35.mode ↔ eligible check_3639ae57cd04_35 e ∧
      e.confirms check_3639ae57cd04_35.conduct = .no ∧ e.refutes check_3639ae57cd04_35.conduct = .yes) ∧
    (review check_3639ae57cd04_35 e = .conflict ↔ eligible check_3639ae57cd04_35 e ∧
      e.confirms check_3639ae57cd04_35.conduct = .yes ∧ e.refutes check_3639ae57cd04_35.conduct = .yes) :=
  outcomes check_3639ae57cd04_35 e
example : tests check_3639ae57cd04_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_ef6133525b40_3 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_ef6133525b40_3 (e : Evidence) :
    (review check_ef6133525b40_3 e = present check_ef6133525b40_3.mode ↔ eligible check_ef6133525b40_3 e ∧
      e.confirms check_ef6133525b40_3.conduct = .yes ∧ e.refutes check_ef6133525b40_3.conduct = .no) ∧
    (review check_ef6133525b40_3 e = absent check_ef6133525b40_3.mode ↔ eligible check_ef6133525b40_3 e ∧
      e.confirms check_ef6133525b40_3.conduct = .no ∧ e.refutes check_ef6133525b40_3.conduct = .yes) ∧
    (review check_ef6133525b40_3 e = .conflict ↔ eligible check_ef6133525b40_3 e ∧
      e.confirms check_ef6133525b40_3.conduct = .yes ∧ e.refutes check_ef6133525b40_3.conduct = .yes) :=
  outcomes check_ef6133525b40_3 e
example : tests check_ef6133525b40_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六条（节选）　地方立法应当丰富立法形式，增强立法的针对性、适用性、可操作性。
应为事项正反记录核对
-/
def check_ef6133525b40_6 : Rule :=
  ⟨"地方立法", .duty, "丰富立法形式，增强立法的针对性、适用性、可操作性"⟩
theorem rule_ef6133525b40_6 (e : Evidence) :
    (review check_ef6133525b40_6 e = present check_ef6133525b40_6.mode ↔ eligible check_ef6133525b40_6 e ∧
      e.confirms check_ef6133525b40_6.conduct = .yes ∧ e.refutes check_ef6133525b40_6.conduct = .no) ∧
    (review check_ef6133525b40_6 e = absent check_ef6133525b40_6.mode ↔ eligible check_ef6133525b40_6 e ∧
      e.confirms check_ef6133525b40_6.conduct = .no ∧ e.refutes check_ef6133525b40_6.conduct = .yes) ∧
    (review check_ef6133525b40_6 e = .conflict ↔ eligible check_ef6133525b40_6 e ∧
      e.confirms check_ef6133525b40_6.conduct = .yes ∧ e.refutes check_ef6133525b40_6.conduct = .yes) :=
  outcomes check_ef6133525b40_6 e
example : tests check_ef6133525b40_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十六条（节选）　单位和个人应当按照所在镇人民政府、街道办事处公布的投放时间和地点，将生活垃圾分类投放到垃圾收集点的相应收集容器中。
应为事项正反记录核对
-/
def check_c7d9b1925f80_16 : Rule :=
  ⟨"单位和个人", .duty, "按照所在镇人民政府、街道办事处公布的投放时间和地点，将生活垃圾分类投放到垃圾收集点的相应收集容器中"⟩
theorem rule_c7d9b1925f80_16 (e : Evidence) :
    (review check_c7d9b1925f80_16 e = present check_c7d9b1925f80_16.mode ↔ eligible check_c7d9b1925f80_16 e ∧
      e.confirms check_c7d9b1925f80_16.conduct = .yes ∧ e.refutes check_c7d9b1925f80_16.conduct = .no) ∧
    (review check_c7d9b1925f80_16 e = absent check_c7d9b1925f80_16.mode ↔ eligible check_c7d9b1925f80_16 e ∧
      e.confirms check_c7d9b1925f80_16.conduct = .no ∧ e.refutes check_c7d9b1925f80_16.conduct = .yes) ∧
    (review check_c7d9b1925f80_16 e = .conflict ↔ eligible check_c7d9b1925f80_16 e ∧
      e.confirms check_c7d9b1925f80_16.conduct = .yes ∧ e.refutes check_c7d9b1925f80_16.conduct = .yes) :=
  outcomes check_c7d9b1925f80_16 e
example : tests check_c7d9b1925f80_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

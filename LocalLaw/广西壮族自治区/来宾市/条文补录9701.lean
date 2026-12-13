import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第十四条（节选）　对新发现的忻城土司不可移动文物，市人民政府文物行政部门、忻城县人民政府文物行政部门应当组织土司研究、文物鉴定等方面的专家进行评估。
应为事项正反记录核对
-/
def check_d6eb366b492e_14 : Rule :=
  ⟨"对新发现的忻城土司不可移动文物，市人民政府文物行政部门、忻城县人民政府文物行政部门", .duty, "组织土司研究、文物鉴定等方面的专家进行评估"⟩
theorem rule_d6eb366b492e_14 (e : Evidence) :
    (review check_d6eb366b492e_14 e = present check_d6eb366b492e_14.mode ↔ eligible check_d6eb366b492e_14 e ∧
      e.confirms check_d6eb366b492e_14.conduct = .yes ∧ e.refutes check_d6eb366b492e_14.conduct = .no) ∧
    (review check_d6eb366b492e_14 e = absent check_d6eb366b492e_14.mode ↔ eligible check_d6eb366b492e_14 e ∧
      e.confirms check_d6eb366b492e_14.conduct = .no ∧ e.refutes check_d6eb366b492e_14.conduct = .yes) ∧
    (review check_d6eb366b492e_14 e = .conflict ↔ eligible check_d6eb366b492e_14 e ∧
      e.confirms check_d6eb366b492e_14.conduct = .yes ∧ e.refutes check_d6eb366b492e_14.conduct = .yes) :=
  outcomes check_d6eb366b492e_14 e
example : tests check_d6eb366b492e_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五条（节选）　立法应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性。
应为事项正反记录核对
-/
def check_7e25c278474b_5 : Rule :=
  ⟨"立法", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释法规等多种形式，增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_7e25c278474b_5 (e : Evidence) :
    (review check_7e25c278474b_5 e = present check_7e25c278474b_5.mode ↔ eligible check_7e25c278474b_5 e ∧
      e.confirms check_7e25c278474b_5.conduct = .yes ∧ e.refutes check_7e25c278474b_5.conduct = .no) ∧
    (review check_7e25c278474b_5 e = absent check_7e25c278474b_5.mode ↔ eligible check_7e25c278474b_5 e ∧
      e.confirms check_7e25c278474b_5.conduct = .no ∧ e.refutes check_7e25c278474b_5.conduct = .yes) ∧
    (review check_7e25c278474b_5 e = .conflict ↔ eligible check_7e25c278474b_5 e ∧
      e.confirms check_7e25c278474b_5.conduct = .yes ∧ e.refutes check_7e25c278474b_5.conduct = .yes) :=
  outcomes check_7e25c278474b_5 e
example : tests check_7e25c278474b_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

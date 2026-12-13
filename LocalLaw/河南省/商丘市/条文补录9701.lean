import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十三条（节选）　中介服务机构不得擅自将承担的服务事项分包、转包、委托给第三方办理。
禁止事项正反记录核对
-/
def check_fb1d9cc573bc_13 : Rule :=
  ⟨"中介服务机构", .ban, "擅自将承担的服务事项分包、转包、委托给第三方办理"⟩
theorem rule_fb1d9cc573bc_13 (e : Evidence) :
    (review check_fb1d9cc573bc_13 e = present check_fb1d9cc573bc_13.mode ↔ eligible check_fb1d9cc573bc_13 e ∧
      e.confirms check_fb1d9cc573bc_13.conduct = .yes ∧ e.refutes check_fb1d9cc573bc_13.conduct = .no) ∧
    (review check_fb1d9cc573bc_13 e = absent check_fb1d9cc573bc_13.mode ↔ eligible check_fb1d9cc573bc_13 e ∧
      e.confirms check_fb1d9cc573bc_13.conduct = .no ∧ e.refutes check_fb1d9cc573bc_13.conduct = .yes) ∧
    (review check_fb1d9cc573bc_13 e = .conflict ↔ eligible check_fb1d9cc573bc_13 e ∧
      e.confirms check_fb1d9cc573bc_13.conduct = .yes ∧ e.refutes check_fb1d9cc573bc_13.conduct = .yes) :=
  outcomes check_fb1d9cc573bc_13 e
example : tests check_fb1d9cc573bc_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文节选
第二十二条（节选）　医务人员应当文明行医，尊重患者，恪守医德。
应为事项正反记录核对
-/
def check_441ce5c388cc_22 : Rule :=
  ⟨"医务人员", .duty, "文明行医，尊重患者，恪守医德"⟩
theorem rule_441ce5c388cc_22 (e : Evidence) :
    (review check_441ce5c388cc_22 e = present check_441ce5c388cc_22.mode ↔ eligible check_441ce5c388cc_22 e ∧
      e.confirms check_441ce5c388cc_22.conduct = .yes ∧ e.refutes check_441ce5c388cc_22.conduct = .no) ∧
    (review check_441ce5c388cc_22 e = absent check_441ce5c388cc_22.mode ↔ eligible check_441ce5c388cc_22 e ∧
      e.confirms check_441ce5c388cc_22.conduct = .no ∧ e.refutes check_441ce5c388cc_22.conduct = .yes) ∧
    (review check_441ce5c388cc_22 e = .conflict ↔ eligible check_441ce5c388cc_22 e ∧
      e.confirms check_441ce5c388cc_22.conduct = .yes ∧ e.refutes check_441ce5c388cc_22.conduct = .yes) :=
  outcomes check_441ce5c388cc_22 e
example : tests check_441ce5c388cc_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

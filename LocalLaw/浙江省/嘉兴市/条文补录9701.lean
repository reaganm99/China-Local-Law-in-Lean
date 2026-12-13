import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十八条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_75f964af02f9_48 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_75f964af02f9_48 (e : Evidence) :
    (review check_75f964af02f9_48 e = present check_75f964af02f9_48.mode ↔ eligible check_75f964af02f9_48 e ∧
      e.confirms check_75f964af02f9_48.conduct = .yes ∧ e.refutes check_75f964af02f9_48.conduct = .no) ∧
    (review check_75f964af02f9_48 e = absent check_75f964af02f9_48.mode ↔ eligible check_75f964af02f9_48 e ∧
      e.confirms check_75f964af02f9_48.conduct = .no ∧ e.refutes check_75f964af02f9_48.conduct = .yes) ∧
    (review check_75f964af02f9_48 e = .conflict ↔ eligible check_75f964af02f9_48 e ∧
      e.confirms check_75f964af02f9_48.conduct = .yes ∧ e.refutes check_75f964af02f9_48.conduct = .yes) :=
  outcomes check_75f964af02f9_48 e
example : tests check_75f964af02f9_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《嘉兴市科创金融促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b
原文节选
第三条（节选）　科创金融促进工作应当坚持政府引导、市场运作，协同创新、互利共享，合规推进、安全可控的原则。
应为事项正反记录核对
-/
def check_5af9795e48ed_3 : Rule :=
  ⟨"科创金融促进工作", .duty, "坚持政府引导、市场运作，协同创新、互利共享，合规推进、安全可控的原则"⟩
theorem rule_5af9795e48ed_3 (e : Evidence) :
    (review check_5af9795e48ed_3 e = present check_5af9795e48ed_3.mode ↔ eligible check_5af9795e48ed_3 e ∧
      e.confirms check_5af9795e48ed_3.conduct = .yes ∧ e.refutes check_5af9795e48ed_3.conduct = .no) ∧
    (review check_5af9795e48ed_3 e = absent check_5af9795e48ed_3.mode ↔ eligible check_5af9795e48ed_3 e ∧
      e.confirms check_5af9795e48ed_3.conduct = .no ∧ e.refutes check_5af9795e48ed_3.conduct = .yes) ∧
    (review check_5af9795e48ed_3 e = .conflict ↔ eligible check_5af9795e48ed_3 e ∧
      e.confirms check_5af9795e48ed_3.conduct = .yes ∧ e.refutes check_5af9795e48ed_3.conduct = .yes) :=
  outcomes check_5af9795e48ed_3 e
example : tests check_5af9795e48ed_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

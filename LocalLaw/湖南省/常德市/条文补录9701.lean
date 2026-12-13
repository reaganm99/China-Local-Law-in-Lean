import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，经主任会议同意，公民可以到会旁听。
可选事项正反记录核对
-/
def check_5754e60f6ea6_29 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时，经主任会议同意，公民", .choice, "到会旁听"⟩
theorem rule_5754e60f6ea6_29 (e : Evidence) :
    (review check_5754e60f6ea6_29 e = present check_5754e60f6ea6_29.mode ↔ eligible check_5754e60f6ea6_29 e ∧
      e.confirms check_5754e60f6ea6_29.conduct = .yes ∧ e.refutes check_5754e60f6ea6_29.conduct = .no) ∧
    (review check_5754e60f6ea6_29 e = absent check_5754e60f6ea6_29.mode ↔ eligible check_5754e60f6ea6_29 e ∧
      e.confirms check_5754e60f6ea6_29.conduct = .no ∧ e.refutes check_5754e60f6ea6_29.conduct = .yes) ∧
    (review check_5754e60f6ea6_29 e = .conflict ↔ eligible check_5754e60f6ea6_29 e ∧
      e.confirms check_5754e60f6ea6_29.conduct = .yes ∧ e.refutes check_5754e60f6ea6_29.conduct = .yes) :=
  outcomes check_5754e60f6ea6_29 e
example : tests check_5754e60f6ea6_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《常德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0f9db85c397f
原文节选
第八条（节选）　设施管理单位应当在显著位置设置明确的厕所、停车场指示标识。
应为事项正反记录核对
-/
def check_4abf8979d4ce_8 : Rule :=
  ⟨"设施管理单位", .duty, "在显著位置设置明确的厕所、停车场指示标识"⟩
theorem rule_4abf8979d4ce_8 (e : Evidence) :
    (review check_4abf8979d4ce_8 e = present check_4abf8979d4ce_8.mode ↔ eligible check_4abf8979d4ce_8 e ∧
      e.confirms check_4abf8979d4ce_8.conduct = .yes ∧ e.refutes check_4abf8979d4ce_8.conduct = .no) ∧
    (review check_4abf8979d4ce_8 e = absent check_4abf8979d4ce_8.mode ↔ eligible check_4abf8979d4ce_8 e ∧
      e.confirms check_4abf8979d4ce_8.conduct = .no ∧ e.refutes check_4abf8979d4ce_8.conduct = .yes) ∧
    (review check_4abf8979d4ce_8 e = .conflict ↔ eligible check_4abf8979d4ce_8 e ∧
      e.confirms check_4abf8979d4ce_8.conduct = .yes ∧ e.refutes check_4abf8979d4ce_8.conduct = .yes) :=
  outcomes check_4abf8979d4ce_8 e
example : tests check_4abf8979d4ce_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

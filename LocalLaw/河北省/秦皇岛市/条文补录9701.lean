import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
原文节选
第六十八条（节选）　地方性法规自施行之日起满一年，市人民政府以及主管地方性法规实施的部门应当就地方性法规实施情况向常务委员会报告。
应为事项正反记录核对
-/
def check_cc8a510eee99_68 : Rule :=
  ⟨"地方性法规自施行之日起满一年，市人民政府以及主管地方性法规实施的部门", .duty, "就地方性法规实施情况向常务委员会报告"⟩
theorem rule_cc8a510eee99_68 (e : Evidence) :
    (review check_cc8a510eee99_68 e = present check_cc8a510eee99_68.mode ↔ eligible check_cc8a510eee99_68 e ∧
      e.confirms check_cc8a510eee99_68.conduct = .yes ∧ e.refutes check_cc8a510eee99_68.conduct = .no) ∧
    (review check_cc8a510eee99_68 e = absent check_cc8a510eee99_68.mode ↔ eligible check_cc8a510eee99_68 e ∧
      e.confirms check_cc8a510eee99_68.conduct = .no ∧ e.refutes check_cc8a510eee99_68.conduct = .yes) ∧
    (review check_cc8a510eee99_68 e = .conflict ↔ eligible check_cc8a510eee99_68 e ∧
      e.confirms check_cc8a510eee99_68.conduct = .yes ∧ e.refutes check_cc8a510eee99_68.conduct = .yes) :=
  outcomes check_cc8a510eee99_68 e
example : tests check_cc8a510eee99_68 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十九条（节选）　负有海绵城市建设监督职责的城管执法、住建、水务、生态环境、林业等主管部门应当将海绵城市建设内容纳入监督范畴，对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查，督促各方责任主体严格履职，确保工程质量和安全。
应为事项正反记录核对
-/
def check_0b9e448314bf_19 : Rule :=
  ⟨"负有海绵城市建设监督职责的城管执法、住建、水务、生态环境、林业等主管部门", .duty, "将海绵城市建设内容纳入监督范畴，对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督检查，督促各方责任主体严格履职，确保工程质量和安全"⟩
theorem rule_0b9e448314bf_19 (e : Evidence) :
    (review check_0b9e448314bf_19 e = present check_0b9e448314bf_19.mode ↔ eligible check_0b9e448314bf_19 e ∧
      e.confirms check_0b9e448314bf_19.conduct = .yes ∧ e.refutes check_0b9e448314bf_19.conduct = .no) ∧
    (review check_0b9e448314bf_19 e = absent check_0b9e448314bf_19.mode ↔ eligible check_0b9e448314bf_19 e ∧
      e.confirms check_0b9e448314bf_19.conduct = .no ∧ e.refutes check_0b9e448314bf_19.conduct = .yes) ∧
    (review check_0b9e448314bf_19 e = .conflict ↔ eligible check_0b9e448314bf_19 e ∧
      e.confirms check_0b9e448314bf_19.conduct = .yes ∧ e.refutes check_0b9e448314bf_19.conduct = .yes) :=
  outcomes check_0b9e448314bf_19 e
example : tests check_0b9e448314bf_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十四条（节选）　业主对公示内容有异议的，物业服务企业应当及时答复。
应为事项正反记录核对
-/
def check_a896823fe225_34 : Rule :=
  ⟨"业主对公示内容有异议的，物业服务企业", .duty, "及时答复"⟩
theorem rule_a896823fe225_34 (e : Evidence) :
    (review check_a896823fe225_34 e = present check_a896823fe225_34.mode ↔ eligible check_a896823fe225_34 e ∧
      e.confirms check_a896823fe225_34.conduct = .yes ∧ e.refutes check_a896823fe225_34.conduct = .no) ∧
    (review check_a896823fe225_34 e = absent check_a896823fe225_34.mode ↔ eligible check_a896823fe225_34 e ∧
      e.confirms check_a896823fe225_34.conduct = .no ∧ e.refutes check_a896823fe225_34.conduct = .yes) ∧
    (review check_a896823fe225_34 e = .conflict ↔ eligible check_a896823fe225_34 e ∧
      e.confirms check_a896823fe225_34.conduct = .yes ∧ e.refutes check_a896823fe225_34.conduct = .yes) :=
  outcomes check_a896823fe225_34 e
example : tests check_a896823fe225_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

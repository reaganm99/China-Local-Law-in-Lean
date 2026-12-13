import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三条（节选）　社会治理促进工作应当坚持中国共产党的领导，按照系统治理、依法治理、综合治理和源头治理相结合的原则，完善政府负责、民主协商、社会协同、公众参与的社会治理体系，建设共建共治共享的社会治理共同体。
应为事项正反记录核对
-/
def check_70dc30a3bc9b_3 : Rule :=
  ⟨"社会治理促进工作", .duty, "坚持中国共产党的领导，按照系统治理、依法治理、综合治理和源头治理相结合的原则，完善政府负责、民主协商、社会协同、公众参与的社会治理体系，建设共建共治共享的社会治理共同体"⟩
theorem rule_70dc30a3bc9b_3 (e : Evidence) :
    (review check_70dc30a3bc9b_3 e = present check_70dc30a3bc9b_3.mode ↔ eligible check_70dc30a3bc9b_3 e ∧
      e.confirms check_70dc30a3bc9b_3.conduct = .yes ∧ e.refutes check_70dc30a3bc9b_3.conduct = .no) ∧
    (review check_70dc30a3bc9b_3 e = absent check_70dc30a3bc9b_3.mode ↔ eligible check_70dc30a3bc9b_3 e ∧
      e.confirms check_70dc30a3bc9b_3.conduct = .no ∧ e.refutes check_70dc30a3bc9b_3.conduct = .yes) ∧
    (review check_70dc30a3bc9b_3 e = .conflict ↔ eligible check_70dc30a3bc9b_3 e ∧
      e.confirms check_70dc30a3bc9b_3.conduct = .yes ∧ e.refutes check_70dc30a3bc9b_3.conduct = .yes) :=
  outcomes check_70dc30a3bc9b_3 e
example : tests check_70dc30a3bc9b_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第三十三条（节选）　各级机关、单位应当畅通和规范群众诉求表达、利益协调、权益保障通道，依法按照各自职责做好信访工作，及时受理、办理信访事项，引导群众依法反映诉求、维护合法权益，推动矛盾纠纷及时就地有效化解。
应为事项正反记录核对
-/
def check_70dc30a3bc9b_33 : Rule :=
  ⟨"各级机关、单位", .duty, "畅通和规范群众诉求表达、利益协调、权益保障通道，依法按照各自职责做好信访工作，及时受理、办理信访事项，引导群众依法反映诉求、维护合法权益，推动矛盾纠纷及时就地有效化解"⟩
theorem rule_70dc30a3bc9b_33 (e : Evidence) :
    (review check_70dc30a3bc9b_33 e = present check_70dc30a3bc9b_33.mode ↔ eligible check_70dc30a3bc9b_33 e ∧
      e.confirms check_70dc30a3bc9b_33.conduct = .yes ∧ e.refutes check_70dc30a3bc9b_33.conduct = .no) ∧
    (review check_70dc30a3bc9b_33 e = absent check_70dc30a3bc9b_33.mode ↔ eligible check_70dc30a3bc9b_33 e ∧
      e.confirms check_70dc30a3bc9b_33.conduct = .no ∧ e.refutes check_70dc30a3bc9b_33.conduct = .yes) ∧
    (review check_70dc30a3bc9b_33 e = .conflict ↔ eligible check_70dc30a3bc9b_33 e ∧
      e.confirms check_70dc30a3bc9b_33.conduct = .yes ∧ e.refutes check_70dc30a3bc9b_33.conduct = .yes) :=
  outcomes check_70dc30a3bc9b_33 e
example : tests check_70dc30a3bc9b_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

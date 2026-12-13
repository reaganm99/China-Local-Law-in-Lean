import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第三条（节选）　养老服务应当坚持政府主导、统筹发展、保障基本、适度普惠、多元参与的原则，构建居家为基础、社区为依托、机构为补充，医养康养相结合、养老事业和养老产业相协同、城乡养老服务均等化的养老服务体系，满足多样化、多层次的养老服务需求。
应为事项正反记录核对
-/
def check_0e62bd00764a_3 : Rule :=
  ⟨"养老服务", .duty, "坚持政府主导、统筹发展、保障基本、适度普惠、多元参与的原则，构建居家为基础、社区为依托、机构为补充，医养康养相结合、养老事业和养老产业相协同、城乡养老服务均等化的养老服务体系，满足多样化、多层次的养老服务需求"⟩
theorem rule_0e62bd00764a_3 (e : Evidence) :
    (review check_0e62bd00764a_3 e = present check_0e62bd00764a_3.mode ↔ eligible check_0e62bd00764a_3 e ∧
      e.confirms check_0e62bd00764a_3.conduct = .yes ∧ e.refutes check_0e62bd00764a_3.conduct = .no) ∧
    (review check_0e62bd00764a_3 e = absent check_0e62bd00764a_3.mode ↔ eligible check_0e62bd00764a_3 e ∧
      e.confirms check_0e62bd00764a_3.conduct = .no ∧ e.refutes check_0e62bd00764a_3.conduct = .yes) ∧
    (review check_0e62bd00764a_3 e = .conflict ↔ eligible check_0e62bd00764a_3 e ∧
      e.confirms check_0e62bd00764a_3.conduct = .yes ∧ e.refutes check_0e62bd00764a_3.conduct = .yes) :=
  outcomes check_0e62bd00764a_3 e
example : tests check_0e62bd00764a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十八条（节选）　物业管理区域的公共收益归全体业主所有，物业服务人应当单独列账，独立核算。
应为事项正反记录核对
-/
def check_445492ab2ce7_28 : Rule :=
  ⟨"物业管理区域的公共收益归全体业主所有，物业服务人", .duty, "单独列账，独立核算"⟩
theorem rule_445492ab2ce7_28 (e : Evidence) :
    (review check_445492ab2ce7_28 e = present check_445492ab2ce7_28.mode ↔ eligible check_445492ab2ce7_28 e ∧
      e.confirms check_445492ab2ce7_28.conduct = .yes ∧ e.refutes check_445492ab2ce7_28.conduct = .no) ∧
    (review check_445492ab2ce7_28 e = absent check_445492ab2ce7_28.mode ↔ eligible check_445492ab2ce7_28 e ∧
      e.confirms check_445492ab2ce7_28.conduct = .no ∧ e.refutes check_445492ab2ce7_28.conduct = .yes) ∧
    (review check_445492ab2ce7_28 e = .conflict ↔ eligible check_445492ab2ce7_28 e ∧
      e.confirms check_445492ab2ce7_28.conduct = .yes ∧ e.refutes check_445492ab2ce7_28.conduct = .yes) :=
  outcomes check_445492ab2ce7_28 e
example : tests check_445492ab2ce7_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第四十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_443cceb2e3e1_42 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_443cceb2e3e1_42 (e : Evidence) :
    (review check_443cceb2e3e1_42 e = present check_443cceb2e3e1_42.mode ↔ eligible check_443cceb2e3e1_42 e ∧
      e.confirms check_443cceb2e3e1_42.conduct = .yes ∧ e.refutes check_443cceb2e3e1_42.conduct = .no) ∧
    (review check_443cceb2e3e1_42 e = absent check_443cceb2e3e1_42.mode ↔ eligible check_443cceb2e3e1_42 e ∧
      e.confirms check_443cceb2e3e1_42.conduct = .no ∧ e.refutes check_443cceb2e3e1_42.conduct = .yes) ∧
    (review check_443cceb2e3e1_42 e = .conflict ↔ eligible check_443cceb2e3e1_42 e ∧
      e.confirms check_443cceb2e3e1_42.conduct = .yes ∧ e.refutes check_443cceb2e3e1_42.conduct = .yes) :=
  outcomes check_443cceb2e3e1_42 e
example : tests check_443cceb2e3e1_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第九条（节选）　建筑外立面的维护管理责任人应当保持建筑外立面整洁、美观、安全。
应为事项正反记录核对
-/
def check_d2c355d8f302_9 : Rule :=
  ⟨"建筑外立面的维护管理责任人", .duty, "保持建筑外立面整洁、美观、安全"⟩
theorem rule_d2c355d8f302_9 (e : Evidence) :
    (review check_d2c355d8f302_9 e = present check_d2c355d8f302_9.mode ↔ eligible check_d2c355d8f302_9 e ∧
      e.confirms check_d2c355d8f302_9.conduct = .yes ∧ e.refutes check_d2c355d8f302_9.conduct = .no) ∧
    (review check_d2c355d8f302_9 e = absent check_d2c355d8f302_9.mode ↔ eligible check_d2c355d8f302_9 e ∧
      e.confirms check_d2c355d8f302_9.conduct = .no ∧ e.refutes check_d2c355d8f302_9.conduct = .yes) ∧
    (review check_d2c355d8f302_9 e = .conflict ↔ eligible check_d2c355d8f302_9 e ∧
      e.confirms check_d2c355d8f302_9.conduct = .yes ∧ e.refutes check_d2c355d8f302_9.conduct = .yes) :=
  outcomes check_d2c355d8f302_9 e
example : tests check_d2c355d8f302_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十条（节选）　依法不需要办理建设项目选址、土地划拨或者土地出让的建设及改造提升类项目，项目主管部门应当明确海绵城市控制指标及相关要求。
应为事项正反记录核对
-/
def check_521d6bdf6a3e_10 : Rule :=
  ⟨"依法不需要办理建设项目选址、土地划拨或者土地出让的建设及改造提升类项目，项目主管部门", .duty, "明确海绵城市控制指标及相关要求"⟩
theorem rule_521d6bdf6a3e_10 (e : Evidence) :
    (review check_521d6bdf6a3e_10 e = present check_521d6bdf6a3e_10.mode ↔ eligible check_521d6bdf6a3e_10 e ∧
      e.confirms check_521d6bdf6a3e_10.conduct = .yes ∧ e.refutes check_521d6bdf6a3e_10.conduct = .no) ∧
    (review check_521d6bdf6a3e_10 e = absent check_521d6bdf6a3e_10.mode ↔ eligible check_521d6bdf6a3e_10 e ∧
      e.confirms check_521d6bdf6a3e_10.conduct = .no ∧ e.refutes check_521d6bdf6a3e_10.conduct = .yes) ∧
    (review check_521d6bdf6a3e_10 e = .conflict ↔ eligible check_521d6bdf6a3e_10 e ∧
      e.confirms check_521d6bdf6a3e_10.conduct = .yes ∧ e.refutes check_521d6bdf6a3e_10.conduct = .yes) :=
  outcomes check_521d6bdf6a3e_10 e
example : tests check_521d6bdf6a3e_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

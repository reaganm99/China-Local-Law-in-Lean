import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第五条（节选）　其他有关部门应当按照各自职责，做好城市市容和环境卫生管理的相关工作。
应为事项正反记录核对
-/
def check_4aadcdb051c4_5 : Rule :=
  ⟨"其他有关部门", .duty, "按照各自职责，做好城市市容和环境卫生管理的相关工作"⟩
theorem rule_4aadcdb051c4_5 (e : Evidence) :
    (review check_4aadcdb051c4_5 e = present check_4aadcdb051c4_5.mode ↔ eligible check_4aadcdb051c4_5 e ∧
      e.confirms check_4aadcdb051c4_5.conduct = .yes ∧ e.refutes check_4aadcdb051c4_5.conduct = .no) ∧
    (review check_4aadcdb051c4_5 e = absent check_4aadcdb051c4_5.mode ↔ eligible check_4aadcdb051c4_5 e ∧
      e.confirms check_4aadcdb051c4_5.conduct = .no ∧ e.refutes check_4aadcdb051c4_5.conduct = .yes) ∧
    (review check_4aadcdb051c4_5 e = .conflict ↔ eligible check_4aadcdb051c4_5 e ∧
      e.confirms check_4aadcdb051c4_5.conduct = .yes ∧ e.refutes check_4aadcdb051c4_5.conduct = .yes) :=
  outcomes check_4aadcdb051c4_5 e
example : tests check_4aadcdb051c4_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第十九条（节选）　道路停车泊位收取停车费的，应当在价格主管部门规定的夜间或者其他时段免费。
应为事项正反记录核对
-/
def check_30470bf9a6cb_19 : Rule :=
  ⟨"道路停车泊位收取停车费的，", .duty, "在价格主管部门规定的夜间或者其他时段免费"⟩
theorem rule_30470bf9a6cb_19 (e : Evidence) :
    (review check_30470bf9a6cb_19 e = present check_30470bf9a6cb_19.mode ↔ eligible check_30470bf9a6cb_19 e ∧
      e.confirms check_30470bf9a6cb_19.conduct = .yes ∧ e.refutes check_30470bf9a6cb_19.conduct = .no) ∧
    (review check_30470bf9a6cb_19 e = absent check_30470bf9a6cb_19.mode ↔ eligible check_30470bf9a6cb_19 e ∧
      e.confirms check_30470bf9a6cb_19.conduct = .no ∧ e.refutes check_30470bf9a6cb_19.conduct = .yes) ∧
    (review check_30470bf9a6cb_19 e = .conflict ↔ eligible check_30470bf9a6cb_19 e ∧
      e.confirms check_30470bf9a6cb_19.conduct = .yes ∧ e.refutes check_30470bf9a6cb_19.conduct = .yes) :=
  outcomes check_30470bf9a6cb_19 e
example : tests check_30470bf9a6cb_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

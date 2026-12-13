import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第二十一条（节选）　从事车辆清洗、维修、装饰的经营者，应当在室内或者院内作业，并对作业场所进出口硬化处理，设置沉淀排污设施，保持场所及周边路面整洁、无污水，地砖无松动。
应为事项正反记录核对
-/
def check_b10c271d7b12_21 : Rule :=
  ⟨"从事车辆清洗、维修、装饰的经营者，", .duty, "在室内或者院内作业，并对作业场所进出口硬化处理，设置沉淀排污设施，保持场所及周边路面整洁、无污水，地砖无松动"⟩
theorem rule_b10c271d7b12_21 (e : Evidence) :
    (review check_b10c271d7b12_21 e = present check_b10c271d7b12_21.mode ↔ eligible check_b10c271d7b12_21 e ∧
      e.confirms check_b10c271d7b12_21.conduct = .yes ∧ e.refutes check_b10c271d7b12_21.conduct = .no) ∧
    (review check_b10c271d7b12_21 e = absent check_b10c271d7b12_21.mode ↔ eligible check_b10c271d7b12_21 e ∧
      e.confirms check_b10c271d7b12_21.conduct = .no ∧ e.refutes check_b10c271d7b12_21.conduct = .yes) ∧
    (review check_b10c271d7b12_21 e = .conflict ↔ eligible check_b10c271d7b12_21 e ∧
      e.confirms check_b10c271d7b12_21.conduct = .yes ∧ e.refutes check_b10c271d7b12_21.conduct = .yes) :=
  outcomes check_b10c271d7b12_21 e
example : tests check_b10c271d7b12_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

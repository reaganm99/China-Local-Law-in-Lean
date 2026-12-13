import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第十五条（节选）　零散工业废水产生单位应当在排污许可证或者排污许可登记表中载明零散工业废水的转移量和转移去向。
应为事项正反记录核对
-/
def check_5075cc15ef91_15 : Rule :=
  ⟨"零散工业废水产生单位", .duty, "在排污许可证或者排污许可登记表中载明零散工业废水的转移量和转移去向"⟩
theorem rule_5075cc15ef91_15 (e : Evidence) :
    (review check_5075cc15ef91_15 e = present check_5075cc15ef91_15.mode ↔ eligible check_5075cc15ef91_15 e ∧
      e.confirms check_5075cc15ef91_15.conduct = .yes ∧ e.refutes check_5075cc15ef91_15.conduct = .no) ∧
    (review check_5075cc15ef91_15 e = absent check_5075cc15ef91_15.mode ↔ eligible check_5075cc15ef91_15 e ∧
      e.confirms check_5075cc15ef91_15.conduct = .no ∧ e.refutes check_5075cc15ef91_15.conduct = .yes) ∧
    (review check_5075cc15ef91_15 e = .conflict ↔ eligible check_5075cc15ef91_15 e ∧
      e.confirms check_5075cc15ef91_15.conduct = .yes ∧ e.refutes check_5075cc15ef91_15.conduct = .yes) :=
  outcomes check_5075cc15ef91_15 e
example : tests check_5075cc15ef91_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第三十四条（节选）　生态环境、住房城乡建设、水务等有关部门应当加强对建设项目施工、运营期间环境风险预警和防控工作的监督和指导。
应为事项正反记录核对
-/
def check_9e981f3d65a4_34 : Rule :=
  ⟨"生态环境、住房城乡建设、水务等有关部门", .duty, "加强对建设项目施工、运营期间环境风险预警和防控工作的监督和指导"⟩
theorem rule_9e981f3d65a4_34 (e : Evidence) :
    (review check_9e981f3d65a4_34 e = present check_9e981f3d65a4_34.mode ↔ eligible check_9e981f3d65a4_34 e ∧
      e.confirms check_9e981f3d65a4_34.conduct = .yes ∧ e.refutes check_9e981f3d65a4_34.conduct = .no) ∧
    (review check_9e981f3d65a4_34 e = absent check_9e981f3d65a4_34.mode ↔ eligible check_9e981f3d65a4_34 e ∧
      e.confirms check_9e981f3d65a4_34.conduct = .no ∧ e.refutes check_9e981f3d65a4_34.conduct = .yes) ∧
    (review check_9e981f3d65a4_34 e = .conflict ↔ eligible check_9e981f3d65a4_34 e ∧
      e.confirms check_9e981f3d65a4_34.conduct = .yes ∧ e.refutes check_9e981f3d65a4_34.conduct = .yes) :=
  outcomes check_9e981f3d65a4_34 e
example : tests check_9e981f3d65a4_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

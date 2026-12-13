import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《娄底市孙水河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f317931e19a3
原文节选
第二十条（节选）　对孙水河流域排污量超出水功能区限制排污总量的地区，孙水河流域县级以上人民政府水行政主管部门应当暂停审批建设项目新增入河排污口。
应为事项正反记录核对
-/
def check_eda45f650239_20 : Rule :=
  ⟨"对孙水河流域排污量超出水功能区限制排污总量的地区，孙水河流域县级以上人民政府水行政主管部门", .duty, "暂停审批建设项目新增入河排污口"⟩
theorem rule_eda45f650239_20 (e : Evidence) :
    (review check_eda45f650239_20 e = present check_eda45f650239_20.mode ↔ eligible check_eda45f650239_20 e ∧
      e.confirms check_eda45f650239_20.conduct = .yes ∧ e.refutes check_eda45f650239_20.conduct = .no) ∧
    (review check_eda45f650239_20 e = absent check_eda45f650239_20.mode ↔ eligible check_eda45f650239_20 e ∧
      e.confirms check_eda45f650239_20.conduct = .no ∧ e.refutes check_eda45f650239_20.conduct = .yes) ∧
    (review check_eda45f650239_20 e = .conflict ↔ eligible check_eda45f650239_20 e ∧
      e.confirms check_eda45f650239_20.conduct = .yes ∧ e.refutes check_eda45f650239_20.conduct = .yes) :=
  outcomes check_eda45f650239_20 e
example : tests check_eda45f650239_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十二条（节选）　经批准的湄江风景名胜区总体规划和详细规划，非经法定程序，任何单位和个人不得修改或者变更。
禁止事项正反记录核对
-/
def check_b65071f4cc50_12 : Rule :=
  ⟨"经批准的湄江风景名胜区总体规划和详细规划，非经法定程序，任何单位和个人", .ban, "修改或者变更"⟩
theorem rule_b65071f4cc50_12 (e : Evidence) :
    (review check_b65071f4cc50_12 e = present check_b65071f4cc50_12.mode ↔ eligible check_b65071f4cc50_12 e ∧
      e.confirms check_b65071f4cc50_12.conduct = .yes ∧ e.refutes check_b65071f4cc50_12.conduct = .no) ∧
    (review check_b65071f4cc50_12 e = absent check_b65071f4cc50_12.mode ↔ eligible check_b65071f4cc50_12 e ∧
      e.confirms check_b65071f4cc50_12.conduct = .no ∧ e.refutes check_b65071f4cc50_12.conduct = .yes) ∧
    (review check_b65071f4cc50_12 e = .conflict ↔ eligible check_b65071f4cc50_12 e ∧
      e.confirms check_b65071f4cc50_12.conduct = .yes ∧ e.refutes check_b65071f4cc50_12.conduct = .yes) :=
  outcomes check_b65071f4cc50_12 e
example : tests check_b65071f4cc50_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

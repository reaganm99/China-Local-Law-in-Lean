import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《随州市曾随文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880
原文节选
第十八条（节选）　对具有重大价值的曾随文化，县级以上人民政府应当支持有关组织或者个人申报省级、国家级非物质文化遗产。
应为事项正反记录核对
-/
def check_8fa10b9555eb_18 : Rule :=
  ⟨"对具有重大价值的曾随文化，县级以上人民政府", .duty, "支持有关组织或者个人申报省级、国家级非物质文化遗产"⟩
theorem rule_8fa10b9555eb_18 (e : Evidence) :
    (review check_8fa10b9555eb_18 e = present check_8fa10b9555eb_18.mode ↔ eligible check_8fa10b9555eb_18 e ∧
      e.confirms check_8fa10b9555eb_18.conduct = .yes ∧ e.refutes check_8fa10b9555eb_18.conduct = .no) ∧
    (review check_8fa10b9555eb_18 e = absent check_8fa10b9555eb_18.mode ↔ eligible check_8fa10b9555eb_18 e ∧
      e.confirms check_8fa10b9555eb_18.conduct = .no ∧ e.refutes check_8fa10b9555eb_18.conduct = .yes) ∧
    (review check_8fa10b9555eb_18 e = .conflict ↔ eligible check_8fa10b9555eb_18 e ∧
      e.confirms check_8fa10b9555eb_18.conduct = .yes ∧ e.refutes check_8fa10b9555eb_18.conduct = .yes) :=
  outcomes check_8fa10b9555eb_18 e
example : tests check_8fa10b9555eb_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

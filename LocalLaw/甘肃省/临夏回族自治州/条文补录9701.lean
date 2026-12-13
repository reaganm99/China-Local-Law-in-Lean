import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四条（节选）　物业管理应当构建党建引领、政府主导、行业自律、业主自治、专业服务、多方参与、协商共建的工作格局。
应为事项正反记录核对
-/
def check_964f80f2700f_4 : Rule :=
  ⟨"物业管理", .duty, "构建党建引领、政府主导、行业自律、业主自治、专业服务、多方参与、协商共建的工作格局"⟩
theorem rule_964f80f2700f_4 (e : Evidence) :
    (review check_964f80f2700f_4 e = present check_964f80f2700f_4.mode ↔ eligible check_964f80f2700f_4 e ∧
      e.confirms check_964f80f2700f_4.conduct = .yes ∧ e.refutes check_964f80f2700f_4.conduct = .no) ∧
    (review check_964f80f2700f_4 e = absent check_964f80f2700f_4.mode ↔ eligible check_964f80f2700f_4 e ∧
      e.confirms check_964f80f2700f_4.conduct = .no ∧ e.refutes check_964f80f2700f_4.conduct = .yes) ∧
    (review check_964f80f2700f_4 e = .conflict ↔ eligible check_964f80f2700f_4 e ∧
      e.confirms check_964f80f2700f_4.conduct = .yes ∧ e.refutes check_964f80f2700f_4.conduct = .yes) :=
  outcomes check_964f80f2700f_4 e
example : tests check_964f80f2700f_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

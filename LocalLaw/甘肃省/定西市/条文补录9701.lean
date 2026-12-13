import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十八条（节选）　住宅小区内共用供热设施日常运行维护、设备维修、二次换热等产生的费用应当计入供热成本。
应为事项正反记录核对
-/
def check_f61ebcd47d51_18 : Rule :=
  ⟨"住宅小区内共用供热设施日常运行维护、设备维修、二次换热等产生的费用", .duty, "计入供热成本"⟩
theorem rule_f61ebcd47d51_18 (e : Evidence) :
    (review check_f61ebcd47d51_18 e = present check_f61ebcd47d51_18.mode ↔ eligible check_f61ebcd47d51_18 e ∧
      e.confirms check_f61ebcd47d51_18.conduct = .yes ∧ e.refutes check_f61ebcd47d51_18.conduct = .no) ∧
    (review check_f61ebcd47d51_18 e = absent check_f61ebcd47d51_18.mode ↔ eligible check_f61ebcd47d51_18 e ∧
      e.confirms check_f61ebcd47d51_18.conduct = .no ∧ e.refutes check_f61ebcd47d51_18.conduct = .yes) ∧
    (review check_f61ebcd47d51_18 e = .conflict ↔ eligible check_f61ebcd47d51_18 e ∧
      e.confirms check_f61ebcd47d51_18.conduct = .yes ∧ e.refutes check_f61ebcd47d51_18.conduct = .yes) :=
  outcomes check_f61ebcd47d51_18 e
example : tests check_f61ebcd47d51_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第十七条（节选）　列入保护名录的不可移动红色资源应当现场设置保护标志。
应为事项正反记录核对
-/
def check_36b7e20ad8e0_17 : Rule :=
  ⟨"列入保护名录的不可移动红色资源", .duty, "现场设置保护标志"⟩
theorem rule_36b7e20ad8e0_17 (e : Evidence) :
    (review check_36b7e20ad8e0_17 e = present check_36b7e20ad8e0_17.mode ↔ eligible check_36b7e20ad8e0_17 e ∧
      e.confirms check_36b7e20ad8e0_17.conduct = .yes ∧ e.refutes check_36b7e20ad8e0_17.conduct = .no) ∧
    (review check_36b7e20ad8e0_17 e = absent check_36b7e20ad8e0_17.mode ↔ eligible check_36b7e20ad8e0_17 e ∧
      e.confirms check_36b7e20ad8e0_17.conduct = .no ∧ e.refutes check_36b7e20ad8e0_17.conduct = .yes) ∧
    (review check_36b7e20ad8e0_17 e = .conflict ↔ eligible check_36b7e20ad8e0_17 e ∧
      e.confirms check_36b7e20ad8e0_17.conduct = .yes ∧ e.refutes check_36b7e20ad8e0_17.conduct = .yes) :=
  outcomes check_36b7e20ad8e0_17 e
example : tests check_36b7e20ad8e0_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

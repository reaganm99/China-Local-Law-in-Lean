import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二十六条（节选）　有关部门应当推进电子证照、电子印章、电子签名等电子材料应用拓展到合同签订、人员招聘、交通出行、文化旅游等服务场景和领域。
应为事项正反记录核对
-/
def check_d8e580e6f49d_26 : Rule :=
  ⟨"有关部门", .duty, "推进电子证照、电子印章、电子签名等电子材料应用拓展到合同签订、人员招聘、交通出行、文化旅游等服务场景和领域"⟩
theorem rule_d8e580e6f49d_26 (e : Evidence) :
    (review check_d8e580e6f49d_26 e = present check_d8e580e6f49d_26.mode ↔ eligible check_d8e580e6f49d_26 e ∧
      e.confirms check_d8e580e6f49d_26.conduct = .yes ∧ e.refutes check_d8e580e6f49d_26.conduct = .no) ∧
    (review check_d8e580e6f49d_26 e = absent check_d8e580e6f49d_26.mode ↔ eligible check_d8e580e6f49d_26 e ∧
      e.confirms check_d8e580e6f49d_26.conduct = .no ∧ e.refutes check_d8e580e6f49d_26.conduct = .yes) ∧
    (review check_d8e580e6f49d_26 e = .conflict ↔ eligible check_d8e580e6f49d_26 e ∧
      e.confirms check_d8e580e6f49d_26.conduct = .yes ∧ e.refutes check_d8e580e6f49d_26.conduct = .yes) :=
  outcomes check_d8e580e6f49d_26 e
example : tests check_d8e580e6f49d_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十条（节选）　区域评估的费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_d8e580e6f49d_30 : Rule :=
  ⟨"区域评估的费用", .ban, "由市场主体承担"⟩
theorem rule_d8e580e6f49d_30 (e : Evidence) :
    (review check_d8e580e6f49d_30 e = present check_d8e580e6f49d_30.mode ↔ eligible check_d8e580e6f49d_30 e ∧
      e.confirms check_d8e580e6f49d_30.conduct = .yes ∧ e.refutes check_d8e580e6f49d_30.conduct = .no) ∧
    (review check_d8e580e6f49d_30 e = absent check_d8e580e6f49d_30.mode ↔ eligible check_d8e580e6f49d_30 e ∧
      e.confirms check_d8e580e6f49d_30.conduct = .no ∧ e.refutes check_d8e580e6f49d_30.conduct = .yes) ∧
    (review check_d8e580e6f49d_30 e = .conflict ↔ eligible check_d8e580e6f49d_30 e ∧
      e.confirms check_d8e580e6f49d_30.conduct = .yes ∧ e.refutes check_d8e580e6f49d_30.conduct = .yes) :=
  outcomes check_d8e580e6f49d_30 e
example : tests check_d8e580e6f49d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十四条（节选）　利用湖区水域举办旅游、文化、体育等活动应当依法审核，报有关行政主管部门审批，在指定的水域进行。
应为事项正反记录核对
-/
def check_4ee2f5f66ba0_24 : Rule :=
  ⟨"利用湖区水域举办旅游、文化、体育等活动", .duty, "依法审核，报有关行政主管部门审批，在指定的水域进行"⟩
theorem rule_4ee2f5f66ba0_24 (e : Evidence) :
    (review check_4ee2f5f66ba0_24 e = present check_4ee2f5f66ba0_24.mode ↔ eligible check_4ee2f5f66ba0_24 e ∧
      e.confirms check_4ee2f5f66ba0_24.conduct = .yes ∧ e.refutes check_4ee2f5f66ba0_24.conduct = .no) ∧
    (review check_4ee2f5f66ba0_24 e = absent check_4ee2f5f66ba0_24.mode ↔ eligible check_4ee2f5f66ba0_24 e ∧
      e.confirms check_4ee2f5f66ba0_24.conduct = .no ∧ e.refutes check_4ee2f5f66ba0_24.conduct = .yes) ∧
    (review check_4ee2f5f66ba0_24 e = .conflict ↔ eligible check_4ee2f5f66ba0_24 e ∧
      e.confirms check_4ee2f5f66ba0_24.conduct = .yes ∧ e.refutes check_4ee2f5f66ba0_24.conduct = .yes) :=
  outcomes check_4ee2f5f66ba0_24 e
example : tests check_4ee2f5f66ba0_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十六条（节选）　市、县区人民政府文物主管部门应当自名录公布之日起一年内完成不可移动红色革命遗址遗迹保护标识的设置。
应为事项正反记录核对
-/
def check_51abef99a56e_16 : Rule :=
  ⟨"市、县区人民政府文物主管部门", .duty, "自名录公布之日起一年内完成不可移动红色革命遗址遗迹保护标识的设置"⟩
theorem rule_51abef99a56e_16 (e : Evidence) :
    (review check_51abef99a56e_16 e = present check_51abef99a56e_16.mode ↔ eligible check_51abef99a56e_16 e ∧
      e.confirms check_51abef99a56e_16.conduct = .yes ∧ e.refutes check_51abef99a56e_16.conduct = .no) ∧
    (review check_51abef99a56e_16 e = absent check_51abef99a56e_16.mode ↔ eligible check_51abef99a56e_16 e ∧
      e.confirms check_51abef99a56e_16.conduct = .no ∧ e.refutes check_51abef99a56e_16.conduct = .yes) ∧
    (review check_51abef99a56e_16 e = .conflict ↔ eligible check_51abef99a56e_16 e ∧
      e.confirms check_51abef99a56e_16.conduct = .yes ∧ e.refutes check_51abef99a56e_16.conduct = .yes) :=
  outcomes check_51abef99a56e_16 e
example : tests check_51abef99a56e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十七条（节选）　列入名录的国有红色革命遗址遗迹保护单位事业性收入，用于红色革命遗址遗迹保护，任何单位或者个人不得侵占、截留、挪用。
禁止事项正反记录核对
-/
def check_51abef99a56e_17 : Rule :=
  ⟨"列入名录的国有红色革命遗址遗迹保护单位事业性收入，用于红色革命遗址遗迹保护，任何单位或者个人", .ban, "侵占、截留、挪用"⟩
theorem rule_51abef99a56e_17 (e : Evidence) :
    (review check_51abef99a56e_17 e = present check_51abef99a56e_17.mode ↔ eligible check_51abef99a56e_17 e ∧
      e.confirms check_51abef99a56e_17.conduct = .yes ∧ e.refutes check_51abef99a56e_17.conduct = .no) ∧
    (review check_51abef99a56e_17 e = absent check_51abef99a56e_17.mode ↔ eligible check_51abef99a56e_17 e ∧
      e.confirms check_51abef99a56e_17.conduct = .no ∧ e.refutes check_51abef99a56e_17.conduct = .yes) ∧
    (review check_51abef99a56e_17 e = .conflict ↔ eligible check_51abef99a56e_17 e ∧
      e.confirms check_51abef99a56e_17.conduct = .yes ∧ e.refutes check_51abef99a56e_17.conduct = .yes) :=
  outcomes check_51abef99a56e_17 e
example : tests check_51abef99a56e_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

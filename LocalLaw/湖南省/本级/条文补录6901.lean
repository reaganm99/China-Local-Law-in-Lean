import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十六条（节选）　施工单位不得擅自调整主要管理人员和技术人员，
擅自行为禁止核对
-/
def check_402b560b7c07_16 : Rule :=
  ⟨"施工单位不得擅自", "", none, true, "调整主要管理人员和技术人员"⟩
theorem rule_402b560b7c07_16 (e : Evidence) :
    review check_402b560b7c07_16 e = .triggered ↔ triggered check_402b560b7c07_16 e :=
  triggered_iff check_402b560b7c07_16 e
example : tests check_402b560b7c07_16 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十三条（节选）　河道整治、航道整治和清淤疏浚等活动产生的砂石由县级以上人民政府按照规定统一处置，不得擅自销售。
擅自行为禁止核对
-/
def check_21f949f58c39_23 : Rule :=
  ⟨"河道整治、航道整治和清淤疏浚等活动产生的砂石由县级以上人民政府按照规定统一处置，不得擅自", "", none, true, "销售"⟩
theorem rule_21f949f58c39_23 (e : Evidence) :
    review check_21f949f58c39_23 e = .triggered ↔ triggered check_21f949f58c39_23 e :=
  triggered_iff check_21f949f58c39_23 e
example : tests check_21f949f58c39_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二十条（节选）　经人民代表大会批准的预算非经法定程序，不得擅自调整。
擅自行为禁止核对
-/
def check_7f6c61f49d03_20 : Rule :=
  ⟨"经人民代表大会批准的预算非经法定程序，不得擅自", "", none, true, "调整"⟩
theorem rule_7f6c61f49d03_20 (e : Evidence) :
    review check_7f6c61f49d03_20 e = .triggered ↔ triggered check_7f6c61f49d03_20 e :=
  triggered_iff check_7f6c61f49d03_20 e
example : tests check_7f6c61f49d03_20 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

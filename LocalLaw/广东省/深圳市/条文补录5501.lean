import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第四十四条（节选）　冒用、涂改、伪造、买卖犬只免疫证明或者其他从事犬只经营活动相关证件、证明的，由畜牧兽医行政管理部门、工商行政管理部门依法处理。
依法办理主体核对
-/
def check_34e6d804f432_44 : Rule := ⟨"冒用、涂改、伪造、买卖犬只免疫证明或者其他从事犬只经营活动相关证件、证明的，", "畜牧兽医行政管理部门、工商行政管理部门", .assigned, "处理"⟩
theorem rule_34e6d804f432_44 (e : Evidence) :
    review check_34e6d804f432_44 e = .confirmed ↔ verified check_34e6d804f432_44 e :=
  verified_iff check_34e6d804f432_44 e
example : tests check_34e6d804f432_44 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十九条（节选）　用人单位为合伙形式的，合伙人对拖欠的员工工资承担连带责任，先行支付拖欠工资的合伙人可以依法向其他合伙人追偿。
依法许可事项核对
-/
def check_6ddc9235b69d_49 : Rule := ⟨"用人单位为合伙形式的，合伙人对拖欠的员工工资承担连带责任，", "先行支付拖欠工资的合伙人", .permission, "向其他合伙人追偿"⟩
theorem rule_6ddc9235b69d_49 (e : Evidence) :
    review check_6ddc9235b69d_49 e = .confirmed ↔ verified check_6ddc9235b69d_49 e :=
  verified_iff check_6ddc9235b69d_49 e
example : tests check_6ddc9235b69d_49 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

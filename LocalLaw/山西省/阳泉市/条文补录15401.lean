import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十八条（节选）　法规解释要求应当以书面形式提出，并载明下列事项：（一）法规名称及需要解释的具体条款；（二）主要争议内容及理由；（三）提议人名称、日期。
连续编号分项核对·逐项要求的履行记录
-/
def check_88a1a68cbcbc_58 : Rule :=
  ⟨"法规解释要求应当以书面形式提出，并载明下列事项：", .duty, ["法规名称及需要解释的具体条款", "主要争议内容及理由", "提议人名称、日期"]⟩
theorem rule_88a1a68cbcbc_58 (e : Evidence) :
    confirmed check_88a1a68cbcbc_58 e = true ↔ e.sameCase = true ∧ e.common check_88a1a68cbcbc_58.head = .yes ∧
      (∃ s ∈ check_88a1a68cbcbc_58.items, matched check_88a1a68cbcbc_58 e s = true) ∧
      (requiresAll check_88a1a68cbcbc_58.mode = true → ∀ s ∈ check_88a1a68cbcbc_58.items, accounted check_88a1a68cbcbc_58 e s = true) :=
  confirmed_iff check_88a1a68cbcbc_58 e
set_option maxRecDepth 4096 in
example : tests check_88a1a68cbcbc_58 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第四十二条（节选）　违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：（一）醉酒驾驶的；（二）超速行驶、逆向行驶、不按规定掉头的；（三）未按照规定安装号牌，故意遮挡、污损号牌的；（四）使用伪造、变造、冒用的电动自行车号牌和行驶证的；（五）驾驶拼装、非法改装和加装妨碍交通安全装置的电动自行车上道路行驶的。
连续编号分项核对·择一事由的触发
-/
def check_6d4f4192b9b5_42 : Rule :=
  ⟨"违反本条例规定，驾驶电动自行车有下列情形之一的，由公安机关交通管理部门处五十元罚款：", .reason, ["醉酒驾驶的", "超速行驶、逆向行驶、不按规定掉头的", "未按照规定安装号牌，故意遮挡、污损号牌的", "使用伪造、变造、冒用的电动自行车号牌和行驶证的", "驾驶拼装、非法改装和加装妨碍交通安全装置的电动自行车上道路行驶的"]⟩
theorem rule_6d4f4192b9b5_42 (e : Evidence) :
    confirmed check_6d4f4192b9b5_42 e = true ↔ e.sameCase = true ∧ e.common check_6d4f4192b9b5_42.head = .yes ∧
      (∃ s ∈ check_6d4f4192b9b5_42.items, matched check_6d4f4192b9b5_42 e s = true) ∧
      (requiresAll check_6d4f4192b9b5_42.mode = true → ∀ s ∈ check_6d4f4192b9b5_42.items, accounted check_6d4f4192b9b5_42 e s = true) :=
  confirmed_iff check_6d4f4192b9b5_42 e
set_option maxRecDepth 4096 in
example : tests check_6d4f4192b9b5_42 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

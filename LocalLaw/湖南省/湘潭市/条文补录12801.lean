import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十一条（节选）　历史建筑保护图则包括：(一)位置、建筑类型、年代、风貌、历史价值等基本情况;(二)核心保护范围和建设控制地带内的保护控制要求;(三)维护修缮要求;(四)合理利用指引;(五)历史建筑保护规划要求的其他内容。
列举事项的分项归属
-/
def check_082a4fa46c50_21 : Rule :=
  ⟨"历史建筑保护图则包括：", .candidate, ["位置、建筑类型、年代、风貌、历史价值等基本情况", "核心保护范围和建设控制地带内的保护控制要求", "维护修缮要求", "合理利用指引", "历史建筑保护规划要求的其他内容"]⟩
theorem rule_082a4fa46c50_21 (e : Evidence) :
    confirmed check_082a4fa46c50_21 e = true ↔ e.sameCase = true ∧ e.common check_082a4fa46c50_21.head = .yes ∧
      (∃ s ∈ check_082a4fa46c50_21.items, matched check_082a4fa46c50_21 e s = true) ∧
      (requiresAll check_082a4fa46c50_21.mode = true → ∀ s ∈ check_082a4fa46c50_21.items, accounted check_082a4fa46c50_21 e s = true) :=
  confirmed_iff check_082a4fa46c50_21 e
set_option maxRecDepth 4096 in
example : tests check_082a4fa46c50_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十七条（节选）　重点治理下列社区不文明行为：（一）在住宅小区楼道、绿地等公共区域乱堆杂物、停放车辆，私自布设电动车充电装置，影响其他车辆通行；（二）在小区的公共区域搭设灵棚等建（构）筑物，抛撒冥纸、焚烧祭品，影响城市市容；（三）违反规定装修作业或者室内产生噪声，干扰他人生产生活。
列举事项的分项归属
-/
def check_d06fbeb054ee_17 : Rule :=
  ⟨"重点治理下列社区不文明行为：", .candidate, ["在住宅小区楼道、绿地等公共区域乱堆杂物、停放车辆，私自布设电动车充电装置，影响其他车辆通行", "在小区的公共区域搭设灵棚等建（构）筑物，抛撒冥纸、焚烧祭品，影响城市市容", "违反规定装修作业或者室内产生噪声，干扰他人生产生活"]⟩
theorem rule_d06fbeb054ee_17 (e : Evidence) :
    confirmed check_d06fbeb054ee_17 e = true ↔ e.sameCase = true ∧ e.common check_d06fbeb054ee_17.head = .yes ∧
      (∃ s ∈ check_d06fbeb054ee_17.items, matched check_d06fbeb054ee_17 e s = true) ∧
      (requiresAll check_d06fbeb054ee_17.mode = true → ∀ s ∈ check_d06fbeb054ee_17.items, accounted check_d06fbeb054ee_17 e s = true) :=
  confirmed_iff check_d06fbeb054ee_17 e
set_option maxRecDepth 4096 in
example : tests check_d06fbeb054ee_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

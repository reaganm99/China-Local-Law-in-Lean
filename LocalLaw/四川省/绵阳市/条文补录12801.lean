import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十五条（节选）　在公共环境卫生方面，重点治理下列行为：（一）随地吐痰、便溺、乱扔垃圾和杂物；（二）违规散发、悬挂、张贴宣传品和广告；（三）在禁止吸烟的场所吸烟；（四）私搭乱建，乱刻乱画；（五）从建（构）筑物内向外抛掷物品。
列举事项的分项归属
-/
def check_b44bda08991f_25 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列行为：", .candidate, ["随地吐痰、便溺、乱扔垃圾和杂物", "违规散发、悬挂、张贴宣传品和广告", "在禁止吸烟的场所吸烟", "私搭乱建，乱刻乱画", "从建（构）筑物内向外抛掷物品"]⟩
theorem rule_b44bda08991f_25 (e : Evidence) :
    confirmed check_b44bda08991f_25 e = true ↔ e.sameCase = true ∧ e.common check_b44bda08991f_25.head = .yes ∧
      (∃ s ∈ check_b44bda08991f_25.items, matched check_b44bda08991f_25 e s = true) ∧
      (requiresAll check_b44bda08991f_25.mode = true → ∀ s ∈ check_b44bda08991f_25.items, accounted check_b44bda08991f_25 e s = true) :=
  confirmed_iff check_b44bda08991f_25 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第二十九条（节选）　在互联网租赁自行车管理方面，重点治理下列行为：（一）使用人不在规定区域内有序停放车辆，影响交通秩序；（二）运营企业不合理配置运营维护人员、引导使用人规范停车、及时清理违规停放和不能正常使用的车辆，影响市容秩序。
列举事项的分项归属
-/
def check_b44bda08991f_29 : Rule :=
  ⟨"在互联网租赁自行车管理方面，重点治理下列行为：", .candidate, ["使用人不在规定区域内有序停放车辆，影响交通秩序", "运营企业不合理配置运营维护人员、引导使用人规范停车、及时清理违规停放和不能正常使用的车辆，影响市容秩序"]⟩
theorem rule_b44bda08991f_29 (e : Evidence) :
    confirmed check_b44bda08991f_29 e = true ↔ e.sameCase = true ∧ e.common check_b44bda08991f_29.head = .yes ∧
      (∃ s ∈ check_b44bda08991f_29.items, matched check_b44bda08991f_29 e s = true) ∧
      (requiresAll check_b44bda08991f_29.mode = true → ∀ s ∈ check_b44bda08991f_29.items, accounted check_b44bda08991f_29 e s = true) :=
  confirmed_iff check_b44bda08991f_29 e
set_option maxRecDepth 4096 in
example : tests check_b44bda08991f_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

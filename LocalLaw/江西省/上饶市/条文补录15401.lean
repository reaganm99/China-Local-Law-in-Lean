import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十六条（节选）　下列事项由市人民代表大会制定法规：（一）本市涉及城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项；（二）涉及市人民代表大会及其常务委员会立法程序的事项；（三）法律规定应当由市人民代表大会立法的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_fd807b6b9127_16 : Rule :=
  ⟨"下列事项由市人民代表大会制定法规：", .candidate, ["本市涉及城乡建设与管理、环境保护、历史文化保护等方面特别重大的事项", "涉及市人民代表大会及其常务委员会立法程序的事项", "法律规定应当由市人民代表大会立法的其他事项"]⟩
theorem rule_fd807b6b9127_16 (e : Evidence) :
    confirmed check_fd807b6b9127_16 e = true ↔ e.sameCase = true ∧ e.common check_fd807b6b9127_16.head = .yes ∧
      (∃ s ∈ check_fd807b6b9127_16.items, matched check_fd807b6b9127_16 e s = true) ∧
      (requiresAll check_fd807b6b9127_16.mode = true → ∀ s ∈ check_fd807b6b9127_16.items, accounted check_fd807b6b9127_16 e s = true) :=
  confirmed_iff check_fd807b6b9127_16 e
set_option maxRecDepth 4096 in
example : tests check_fd807b6b9127_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十七条（节选）　本市涉及城乡建设与管理、环境保护、历史文化保护等方面的下列一般事项，由市人民代表大会常务委员会制定法规：（一）为了执行法律、行政法规或者本省地方性法规的规定，需要根据本市实际情况作具体规定的事项；（二）属于本市地方性事务需要制定法规的事项；（三）法律规定可以由市人民代表大会常务委员会立法的其他事项；（四）市人民代表大会授权立法的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_fd807b6b9127_27 : Rule :=
  ⟨"本市涉及城乡建设与管理、环境保护、历史文化保护等方面的下列一般事项，由市人民代表大会常务委员会制定法规：", .candidate, ["为了执行法律、行政法规或者本省地方性法规的规定，需要根据本市实际情况作具体规定的事项", "属于本市地方性事务需要制定法规的事项", "法律规定可以由市人民代表大会常务委员会立法的其他事项", "市人民代表大会授权立法的事项"]⟩
theorem rule_fd807b6b9127_27 (e : Evidence) :
    confirmed check_fd807b6b9127_27 e = true ↔ e.sameCase = true ∧ e.common check_fd807b6b9127_27.head = .yes ∧
      (∃ s ∈ check_fd807b6b9127_27.items, matched check_fd807b6b9127_27 e s = true) ∧
      (requiresAll check_fd807b6b9127_27.mode = true → ∀ s ∈ check_fd807b6b9127_27.items, accounted check_fd807b6b9127_27 e s = true) :=
  confirmed_iff check_fd807b6b9127_27 e
set_option maxRecDepth 4096 in
example : tests check_fd807b6b9127_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十条（节选）　代表性传承人应当履行下列义务：（一）开展传承活动，培养后继人才；（二）妥善保存相关的实物、资料；（三）配合自治州、县（市）人民政府文化行政主管部门和其他有关部门进行非物质文化遗产调查；（四）参与非物质文化遗产公益性宣传等活动。
连续编号分项核对·逐项要求的履行记录
-/
def check_c2540e3171f2_20 : Rule :=
  ⟨"代表性传承人应当履行下列义务：", .duty, ["开展传承活动，培养后继人才", "妥善保存相关的实物、资料", "配合自治州、县（市）人民政府文化行政主管部门和其他有关部门进行非物质文化遗产调查", "参与非物质文化遗产公益性宣传等活动"]⟩
theorem rule_c2540e3171f2_20 (e : Evidence) :
    confirmed check_c2540e3171f2_20 e = true ↔ e.sameCase = true ∧ e.common check_c2540e3171f2_20.head = .yes ∧
      (∃ s ∈ check_c2540e3171f2_20.items, matched check_c2540e3171f2_20 e s = true) ∧
      (requiresAll check_c2540e3171f2_20.mode = true → ∀ s ∈ check_c2540e3171f2_20.items, accounted check_c2540e3171f2_20 e s = true) :=
  confirmed_iff check_c2540e3171f2_20 e
set_option maxRecDepth 4096 in
example : tests check_c2540e3171f2_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement

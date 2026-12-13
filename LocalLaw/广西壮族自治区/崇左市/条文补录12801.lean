import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《崇左市壮族天琴艺术传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6
原文节选
第八条（节选）　壮族天琴艺术传承发展经费主要用于以下事项：（一）壮族天琴艺术保护；（二）壮族天琴艺术传承体验设施建设与维护；（三）壮族天琴艺术学术研究、人才培养、艺术创作、宣传展示、作品出版、交流合作，教材编制、教育培训、乐器采购等；（四）传承发展壮族天琴艺术的其他事项。
列举事项的分项归属
-/
def check_5f4d92354701_8 : Rule :=
  ⟨"壮族天琴艺术传承发展经费主要用于以下事项：", .candidate, ["壮族天琴艺术保护", "壮族天琴艺术传承体验设施建设与维护", "壮族天琴艺术学术研究、人才培养、艺术创作、宣传展示、作品出版、交流合作，教材编制、教育培训、乐器采购等", "传承发展壮族天琴艺术的其他事项"]⟩
theorem rule_5f4d92354701_8 (e : Evidence) :
    confirmed check_5f4d92354701_8 e = true ↔ e.sameCase = true ∧ e.common check_5f4d92354701_8.head = .yes ∧
      (∃ s ∈ check_5f4d92354701_8.items, matched check_5f4d92354701_8 e s = true) ∧
      (requiresAll check_5f4d92354701_8.mode = true → ∀ s ∈ check_5f4d92354701_8.items, accounted check_5f4d92354701_8 e s = true) :=
  confirmed_iff check_5f4d92354701_8 e
set_option maxRecDepth 4096 in
example : tests check_5f4d92354701_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

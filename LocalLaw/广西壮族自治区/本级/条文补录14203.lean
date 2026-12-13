import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第七十一条（节选）　二、巴马盘阳河流域生态环境重点保护区域包括：（一）巴马盘阳河源头；（二）巴马盘阳河干流，自天峨县纳直乡当里村至巴马镇那湾屯赐福湖入口处；（三）凤山县的坡心河；（四）巴马瑶族自治县的命河和巴马河、所略水库；（五）东兰县的洪龙（东平）河及其中下游巴马瑶族自治县的龙洪河。
列举事项的分项归属
-/
def check_43f787d9297f_71 : Rule :=
  ⟨"二、巴马盘阳河流域生态环境重点保护区域包括：", .candidate, ["巴马盘阳河源头", "巴马盘阳河干流，自天峨县纳直乡当里村至巴马镇那湾屯赐福湖入口处", "凤山县的坡心河", "巴马瑶族自治县的命河和巴马河、所略水库", "东兰县的洪龙（东平）河及其中下游巴马瑶族自治县的龙洪河"]⟩
theorem rule_43f787d9297f_71 (e : Evidence) :
    confirmed check_43f787d9297f_71 e = true ↔ e.sameCase = true ∧ e.common check_43f787d9297f_71.head = .yes ∧
      (∃ s ∈ check_43f787d9297f_71.items, matched check_43f787d9297f_71 e s = true) ∧
      (requiresAll check_43f787d9297f_71.mode = true → ∀ s ∈ check_43f787d9297f_71.items, accounted check_43f787d9297f_71 e s = true) :=
  confirmed_iff check_43f787d9297f_71 e
set_option maxRecDepth 4096 in
example : tests check_43f787d9297f_71 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

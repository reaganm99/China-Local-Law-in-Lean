import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十二条（节选）　工业遗产认定的重点范围：（一）具有历史阶段标志性和行业代表性，与工业发展有关的生产生活建（构）筑物及其他设施等不可移动的工业遗存；（二）与工业发展有关的工业生产设备、生产和运输工具、办公和生活用具、企业档案及杰出人物事迹等可移动的工业遗存；（三）具有标志性或者时代性工业产品；（四）非物质形态的工业信息，包括生产技术、生产技能、配方、商号、企业文化等；（五）具有明显可再利用价值的工业遗存；（六）其他与铜陵工业发展密切相关需要保护的工业遗存。
列举事项的分项归属
-/
def check_6215f8bd69db_12 : Rule :=
  ⟨"工业遗产认定的重点范围：", .candidate, ["具有历史阶段标志性和行业代表性，与工业发展有关的生产生活建（构）筑物及其他设施等不可移动的工业遗存", "与工业发展有关的工业生产设备、生产和运输工具、办公和生活用具、企业档案及杰出人物事迹等可移动的工业遗存", "具有标志性或者时代性工业产品", "非物质形态的工业信息，包括生产技术、生产技能、配方、商号、企业文化等", "具有明显可再利用价值的工业遗存", "其他与铜陵工业发展密切相关需要保护的工业遗存"]⟩
theorem rule_6215f8bd69db_12 (e : Evidence) :
    confirmed check_6215f8bd69db_12 e = true ↔ e.sameCase = true ∧ e.common check_6215f8bd69db_12.head = .yes ∧
      (∃ s ∈ check_6215f8bd69db_12.items, matched check_6215f8bd69db_12 e s = true) ∧
      (requiresAll check_6215f8bd69db_12.mode = true → ∀ s ∈ check_6215f8bd69db_12.items, accounted check_6215f8bd69db_12 e s = true) :=
  confirmed_iff check_6215f8bd69db_12 e
set_option maxRecDepth 4096 in
example : tests check_6215f8bd69db_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

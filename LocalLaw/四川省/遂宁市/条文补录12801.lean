import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第十六条（节选）　在公共环境卫生方面，重点治理下列不文明行为：（一）随地吐痰、便溺；（二）乱扔垃圾、乱倒污水；（三）在禁止吸烟的公共场所吸烟；（四）禁止吸烟公共场所管理单位未设置禁止吸烟标识，对吸烟行为未予以劝阻或者未向有关部门报告；（五）在饮用水水源一级保护区和景观河道、湖泊内游泳、垂钓。
列举事项的分项归属
-/
def check_5414b83900be_16 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列不文明行为：", .candidate, ["随地吐痰、便溺", "乱扔垃圾、乱倒污水", "在禁止吸烟的公共场所吸烟", "禁止吸烟公共场所管理单位未设置禁止吸烟标识，对吸烟行为未予以劝阻或者未向有关部门报告", "在饮用水水源一级保护区和景观河道、湖泊内游泳、垂钓"]⟩
theorem rule_5414b83900be_16 (e : Evidence) :
    confirmed check_5414b83900be_16 e = true ↔ e.sameCase = true ∧ e.common check_5414b83900be_16.head = .yes ∧
      (∃ s ∈ check_5414b83900be_16.items, matched check_5414b83900be_16 e s = true) ∧
      (requiresAll check_5414b83900be_16.mode = true → ∀ s ∈ check_5414b83900be_16.items, accounted check_5414b83900be_16 e s = true) :=
  confirmed_iff check_5414b83900be_16 e
set_option maxRecDepth 4096 in
example : tests check_5414b83900be_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第十七条（节选）　下列区域不得设置建筑垃圾固定消纳场所：（一）地质结构不良、地层破碎或者有滑动崩塌危险的地区；（二）饮用水水源保护区；（三）河流、湖泊、水库等水域保护区；（四）法律、法规、规章规定不得设置的其他区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_5652cb56fbaf_17 : Rule :=
  ⟨"下列区域不得设置建筑垃圾固定消纳场所：", .prohibited, ["地质结构不良、地层破碎或者有滑动崩塌危险的地区", "饮用水水源保护区", "河流、湖泊、水库等水域保护区", "法律、法规、规章规定不得设置的其他区域"]⟩
theorem rule_5652cb56fbaf_17 (e : Evidence) :
    confirmed check_5652cb56fbaf_17 e = true ↔ e.sameCase = true ∧ e.common check_5652cb56fbaf_17.head = .yes ∧
      (∃ s ∈ check_5652cb56fbaf_17.items, matched check_5652cb56fbaf_17 e s = true) ∧
      (requiresAll check_5652cb56fbaf_17.mode = true → ∀ s ∈ check_5652cb56fbaf_17.items, accounted check_5652cb56fbaf_17 e s = true) :=
  confirmed_iff check_5652cb56fbaf_17 e
set_option maxRecDepth 4096 in
example : tests check_5652cb56fbaf_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第十四条（节选）　公民应当维护乡风文明，遵守下列行为规范：（一）不在公路上打场晒粮、堆放杂物等；（二）不随意排放粪污、粪便，不乱扔农药、肥料包装物和农用地膜等废弃物，不乱倒垃圾；（三）不在禁止的区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；（四）其他应当遵守的乡风文明行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_8467c397cbfe_14 : Rule :=
  ⟨"公民应当维护乡风文明，遵守下列行为规范：", .duty, ["不在公路上打场晒粮、堆放杂物等", "不随意排放粪污、粪便，不乱扔农药、肥料包装物和农用地膜等废弃物，不乱倒垃圾", "不在禁止的区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质", "其他应当遵守的乡风文明行为规范"]⟩
theorem rule_8467c397cbfe_14 (e : Evidence) :
    confirmed check_8467c397cbfe_14 e = true ↔ e.sameCase = true ∧ e.common check_8467c397cbfe_14.head = .yes ∧
      (∃ s ∈ check_8467c397cbfe_14.items, matched check_8467c397cbfe_14 e s = true) ∧
      (requiresAll check_8467c397cbfe_14.mode = true → ∀ s ∈ check_8467c397cbfe_14.items, accounted check_8467c397cbfe_14 e s = true) :=
  confirmed_iff check_8467c397cbfe_14 e
set_option maxRecDepth 4096 in
example : tests check_8467c397cbfe_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement

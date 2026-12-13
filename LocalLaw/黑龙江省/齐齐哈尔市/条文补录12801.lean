import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十九条（节选）　下列区域内禁止建造墓地：（一）耕地、林地；（二）公园、风景区、名胜古迹和湿地、文物保护区；（三）水库、江河堤坝和水源保护区边缘3000米以内；（四）铁路及公路主干线两侧各1000米以内。
列举禁令的行为命中
-/
def check_4c6156388635_19 : Rule :=
  ⟨"下列区域内禁止建造墓地：", .prohibited, ["耕地、林地", "公园、风景区、名胜古迹和湿地、文物保护区", "水库、江河堤坝和水源保护区边缘3000米以内", "铁路及公路主干线两侧各1000米以内"]⟩
theorem rule_4c6156388635_19 (e : Evidence) :
    confirmed check_4c6156388635_19 e = true ↔ e.sameCase = true ∧ e.common check_4c6156388635_19.head = .yes ∧
      (∃ s ∈ check_4c6156388635_19.items, matched check_4c6156388635_19 e s = true) ∧
      (requiresAll check_4c6156388635_19.mode = true → ∀ s ∈ check_4c6156388635_19.items, accounted check_4c6156388635_19 e s = true) :=
  confirmed_iff check_4c6156388635_19 e
set_option maxRecDepth 4096 in
example : tests check_4c6156388635_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

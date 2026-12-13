import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十六条（节选）　城市绿地管理养护责任人按下列规定确定：（一）政府投资建设的城市绿地，由市、区人民政府指定或者委托的单位负责；（二）单位土地使用权范围内的城市绿地，由该单位负责；（三）居住用地附属绿地，实行物业服务的居住区，由物业服务人负责；未实行物业服务的居住区，由业主或者其委托的单位、人员负责；（四）建设工程范围内保留的城市绿地，在建设质保期间由建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_5beb8b9688e2_16 : Rule :=
  ⟨"城市绿地管理养护责任人按下列规定确定：", .candidate, ["政府投资建设的城市绿地，由市、区人民政府指定或者委托的单位负责", "单位土地使用权范围内的城市绿地，由该单位负责", "居住用地附属绿地，实行物业服务的居住区，由物业服务人负责；未实行物业服务的居住区，由业主或者其委托的单位、人员负责", "建设工程范围内保留的城市绿地，在建设质保期间由建设单位负责"]⟩
theorem rule_5beb8b9688e2_16 (e : Evidence) :
    confirmed check_5beb8b9688e2_16 e = true ↔ e.sameCase = true ∧ e.common check_5beb8b9688e2_16.head = .yes ∧
      (∃ s ∈ check_5beb8b9688e2_16.items, matched check_5beb8b9688e2_16 e s = true) ∧
      (requiresAll check_5beb8b9688e2_16.mode = true → ∀ s ∈ check_5beb8b9688e2_16.items, accounted check_5beb8b9688e2_16 e s = true) :=
  confirmed_iff check_5beb8b9688e2_16 e
set_option maxRecDepth 4096 in
example : tests check_5beb8b9688e2_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十五条（节选）　市、县（区）人民政府可以对有下列行为的单位和个人给予表彰、奖励：（一）从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的；（二）将个人收藏的与非物质文化遗产密切相关的代表性物品、资料捐赠给政府或者委托给政府设立的公共文化机构收藏、保管、展出的；（三）对保护和传承非物质文化遗产作出突出贡献的；（四）积极检举、揭发、制止破坏非物质文化遗产行为的；（五）其他应当给予表彰、奖励的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_167d3175d0d2_25 : Rule :=
  ⟨"市、县（区）人民政府可以对有下列行为的单位和个人给予表彰、奖励：", .candidate, ["从事非物质文化遗产抢救、挖掘、收集、整理、教学、宣传、出版、研究工作成绩显著的", "将个人收藏的与非物质文化遗产密切相关的代表性物品、资料捐赠给政府或者委托给政府设立的公共文化机构收藏、保管、展出的", "对保护和传承非物质文化遗产作出突出贡献的", "积极检举、揭发、制止破坏非物质文化遗产行为的", "其他应当给予表彰、奖励的情形"]⟩
theorem rule_167d3175d0d2_25 (e : Evidence) :
    confirmed check_167d3175d0d2_25 e = true ↔ e.sameCase = true ∧ e.common check_167d3175d0d2_25.head = .yes ∧
      (∃ s ∈ check_167d3175d0d2_25.items, matched check_167d3175d0d2_25 e s = true) ∧
      (requiresAll check_167d3175d0d2_25.mode = true → ∀ s ∈ check_167d3175d0d2_25.items, accounted check_167d3175d0d2_25 e s = true) :=
  confirmed_iff check_167d3175d0d2_25 e
set_option maxRecDepth 4096 in
example : tests check_167d3175d0d2_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

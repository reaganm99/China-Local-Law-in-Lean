import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十三条（节选）　主席团的职责：（一）主持会议；（二）领导大会各委员会的工作；（三）组织审议议案和有关报告；（四）听取各代表团团长关于议案和有关报告的审议情况报告，向会议提出关于议案和有关报告的决议草案；（五）提出选举办法草案；（六）提出会议选举的各项人选；（七）主持会议选举；（八）决定议案、罢免案、质询案的审议程序及处理意见；（九）发布公告；（十）其他事项。
职责清单中适用项目的记录
-/
def check_7088bbed4a44_13 : Rule :=
  ⟨"主席团的职责：", .role, ["主持会议", "领导大会各委员会的工作", "组织审议议案和有关报告", "听取各代表团团长关于议案和有关报告的审议情况报告，向会议提出关于议案和有关报告的决议草案", "提出选举办法草案", "提出会议选举的各项人选", "主持会议选举", "决定议案、罢免案、质询案的审议程序及处理意见", "发布公告", "其他事项"]⟩
theorem rule_7088bbed4a44_13 (e : Evidence) :
    confirmed check_7088bbed4a44_13 e = true ↔ e.sameCase = true ∧ e.common check_7088bbed4a44_13.head = .yes ∧
      (∃ s ∈ check_7088bbed4a44_13.items, matched check_7088bbed4a44_13 e s = true) ∧
      (requiresAll check_7088bbed4a44_13.mode = true → ∀ s ∈ check_7088bbed4a44_13.items, accounted check_7088bbed4a44_13 e s = true) :=
  confirmed_iff check_7088bbed4a44_13 e
set_option maxRecDepth 4096 in
example : tests check_7088bbed4a44_13 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第九条（节选）　湾长制工作机构主要承担下列湾长制的日常实施工作：（一）督促、协调落实湾长确定的事项;（二）组织编制海湾管理保护方案，协调、配合做好组织实施工作;（三）协助湾长做好巡查海湾工作，准备相关巡查资料，协调安排相关检测事宜;（四）开展湾长制宣传教育工作;（五）其他湾长制日常实施工作。
列举事项的分项归属
-/
def check_cf4085c03796_9 : Rule :=
  ⟨"湾长制工作机构主要承担下列湾长制的日常实施工作：", .candidate, ["督促、协调落实湾长确定的事项", "组织编制海湾管理保护方案，协调、配合做好组织实施工作", "协助湾长做好巡查海湾工作，准备相关巡查资料，协调安排相关检测事宜", "开展湾长制宣传教育工作", "其他湾长制日常实施工作"]⟩
theorem rule_cf4085c03796_9 (e : Evidence) :
    confirmed check_cf4085c03796_9 e = true ↔ e.sameCase = true ∧ e.common check_cf4085c03796_9.head = .yes ∧
      (∃ s ∈ check_cf4085c03796_9.items, matched check_cf4085c03796_9 e s = true) ∧
      (requiresAll check_cf4085c03796_9.mode = true → ∀ s ∈ check_cf4085c03796_9.items, accounted check_cf4085c03796_9 e s = true) :=
  confirmed_iff check_cf4085c03796_9 e
set_option maxRecDepth 4096 in
example : tests check_cf4085c03796_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十二条（节选）　下列场所禁止吸烟：（一）室内公共场所和公共交通工具内；（二）未成年人集中学习、活动的场所；（三）法律、法规规定的其他禁止吸烟的场所。
列举禁令的行为命中
-/
def check_6b5b02c7cf71_22 : Rule :=
  ⟨"下列场所禁止吸烟：", .prohibited, ["室内公共场所和公共交通工具内", "未成年人集中学习、活动的场所", "法律、法规规定的其他禁止吸烟的场所"]⟩
theorem rule_6b5b02c7cf71_22 (e : Evidence) :
    confirmed check_6b5b02c7cf71_22 e = true ↔ e.sameCase = true ∧ e.common check_6b5b02c7cf71_22.head = .yes ∧
      (∃ s ∈ check_6b5b02c7cf71_22.items, matched check_6b5b02c7cf71_22 e s = true) ∧
      (requiresAll check_6b5b02c7cf71_22.mode = true → ∀ s ∈ check_6b5b02c7cf71_22.items, accounted check_6b5b02c7cf71_22 e s = true) :=
  confirmed_iff check_6b5b02c7cf71_22 e
set_option maxRecDepth 4096 in
example : tests check_6b5b02c7cf71_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

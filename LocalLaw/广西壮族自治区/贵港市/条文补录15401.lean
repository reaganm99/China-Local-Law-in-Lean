import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第十四条（节选）　招牌设置有下列情形的，纳入户外广告管理：（一）招牌设置地点不在本单位经营地、办公地的；（二）将招牌设施更改为户外广告设施的。
连续编号分项核对·列举事项的分项归属
-/
def check_25818a237a10_14 : Rule :=
  ⟨"招牌设置有下列情形的，纳入户外广告管理：", .candidate, ["招牌设置地点不在本单位经营地、办公地的", "将招牌设施更改为户外广告设施的"]⟩
theorem rule_25818a237a10_14 (e : Evidence) :
    confirmed check_25818a237a10_14 e = true ↔ e.sameCase = true ∧ e.common check_25818a237a10_14.head = .yes ∧
      (∃ s ∈ check_25818a237a10_14.items, matched check_25818a237a10_14 e s = true) ∧
      (requiresAll check_25818a237a10_14.mode = true → ∀ s ∈ check_25818a237a10_14.items, accounted check_25818a237a10_14 e s = true) :=
  confirmed_iff check_25818a237a10_14 e
set_option maxRecDepth 4096 in
example : tests check_25818a237a10_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十三条（节选）　本条例重点保护下列自然资源和人文资源：（一）北帝山、阆石山、罗恒峰、大西山、四方山、瑶鹰嘴山和阿婆揽孙山等自然山体；（二）田贵水库，大山河、国安河、大湟江、邓塘河等及其支流，以及溪流、山塘、泉水等地表水和地下水；（三）大壁虎、黑冠鹃隼、黑鸢、大鲵（娃娃鱼）、短尾猴等野生动物及其栖息地；（四）罗汉松、红豆杉、桫椤、红椿、华南五针松等野生植物；（五）大鹏村石门屯、下泽屯、花洲村等传统村落和罗德村大坪屯等民族特色村寨；（六）与太平天国运动有关的文物保护单位和古迹，与梁嵩等重要历史人物有关的文物古迹、古建筑等历史文化遗产；（七）其他需要列入重点保护的资源。
连续编号分项核对·列举事项的分项归属
-/
def check_9010004980d3_13 : Rule :=
  ⟨"本条例重点保护下列自然资源和人文资源：", .candidate, ["北帝山、阆石山、罗恒峰、大西山、四方山、瑶鹰嘴山和阿婆揽孙山等自然山体", "田贵水库，大山河、国安河、大湟江、邓塘河等及其支流，以及溪流、山塘、泉水等地表水和地下水", "大壁虎、黑冠鹃隼、黑鸢、大鲵（娃娃鱼）、短尾猴等野生动物及其栖息地", "罗汉松、红豆杉、桫椤、红椿、华南五针松等野生植物", "大鹏村石门屯、下泽屯、花洲村等传统村落和罗德村大坪屯等民族特色村寨", "与太平天国运动有关的文物保护单位和古迹，与梁嵩等重要历史人物有关的文物古迹、古建筑等历史文化遗产", "其他需要列入重点保护的资源"]⟩
theorem rule_9010004980d3_13 (e : Evidence) :
    confirmed check_9010004980d3_13 e = true ↔ e.sameCase = true ∧ e.common check_9010004980d3_13.head = .yes ∧
      (∃ s ∈ check_9010004980d3_13.items, matched check_9010004980d3_13 e s = true) ∧
      (requiresAll check_9010004980d3_13.mode = true → ∀ s ∈ check_9010004980d3_13.items, accounted check_9010004980d3_13 e s = true) :=
  confirmed_iff check_9010004980d3_13 e
set_option maxRecDepth 4096 in
example : tests check_9010004980d3_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

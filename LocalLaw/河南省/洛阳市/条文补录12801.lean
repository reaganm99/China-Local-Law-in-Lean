import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十三条（节选）　控制保护区、特别保护区范围如下：（一）地下车站、隧道结构、电缆通道结构外边线外侧五十米内为控制保护区，十米内为特别保护区；（二）地面和高架车站以及线路轨道结构外边线外侧三十米内为控制保护区，十米内为特别保护区；（三）出入口、风亭（井）、冷却塔及其他空调室外机、控制中心、变电站等建筑物、构筑物结构外边和场地用地范围外侧十米内为控制保护区，五米内为特别保护区；（四）城市轨道交通过河、湖隧道或者桥梁结构外边线两侧各一百米内为控制保护区，五十米内为特别保护区。
列举事项的分项归属
-/
def check_cbeff2c52096_23 : Rule :=
  ⟨"控制保护区、特别保护区范围如下：", .candidate, ["地下车站、隧道结构、电缆通道结构外边线外侧五十米内为控制保护区，十米内为特别保护区", "地面和高架车站以及线路轨道结构外边线外侧三十米内为控制保护区，十米内为特别保护区", "出入口、风亭（井）、冷却塔及其他空调室外机、控制中心、变电站等建筑物、构筑物结构外边和场地用地范围外侧十米内为控制保护区，五米内为特别保护区", "城市轨道交通过河、湖隧道或者桥梁结构外边线两侧各一百米内为控制保护区，五十米内为特别保护区"]⟩
theorem rule_cbeff2c52096_23 (e : Evidence) :
    confirmed check_cbeff2c52096_23 e = true ↔ e.sameCase = true ∧ e.common check_cbeff2c52096_23.head = .yes ∧
      (∃ s ∈ check_cbeff2c52096_23.items, matched check_cbeff2c52096_23 e s = true) ∧
      (requiresAll check_cbeff2c52096_23.mode = true → ∀ s ∈ check_cbeff2c52096_23.items, accounted check_cbeff2c52096_23 e s = true) :=
  confirmed_iff check_cbeff2c52096_23 e
set_option maxRecDepth 4096 in
example : tests check_cbeff2c52096_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十三条（节选）　以下项目纳入年度政府投资项目计划：（一）续建项目；（二）国家和省级投资建设要求市级配套资金的项目；（三）已完成初步设计和概算审批或者资金申请报告审批的新开工项目。
列举事项的分项归属
-/
def check_7af87f512e5e_13 : Rule :=
  ⟨"以下项目纳入年度政府投资项目计划：", .candidate, ["续建项目", "国家和省级投资建设要求市级配套资金的项目", "已完成初步设计和概算审批或者资金申请报告审批的新开工项目"]⟩
theorem rule_7af87f512e5e_13 (e : Evidence) :
    confirmed check_7af87f512e5e_13 e = true ↔ e.sameCase = true ∧ e.common check_7af87f512e5e_13.head = .yes ∧
      (∃ s ∈ check_7af87f512e5e_13.items, matched check_7af87f512e5e_13 e s = true) ∧
      (requiresAll check_7af87f512e5e_13.mode = true → ∀ s ∈ check_7af87f512e5e_13.items, accounted check_7af87f512e5e_13 e s = true) :=
  confirmed_iff check_7af87f512e5e_13 e
set_option maxRecDepth 4096 in
example : tests check_7af87f512e5e_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第五条（节选）　法制宣传教育的基本内容：（一）宪法和国家基本法律；（二）与社会主义市场经济相关的法律、法规；（三）与维护国家安全和社会稳定、促进经济社会发展相关的法律、法规；（四）与公民权利义务密切相关的法律、法规。
列举事项的分项归属
-/
def check_745bc3093c10_5 : Rule :=
  ⟨"法制宣传教育的基本内容：", .candidate, ["宪法和国家基本法律", "与社会主义市场经济相关的法律、法规", "与维护国家安全和社会稳定、促进经济社会发展相关的法律、法规", "与公民权利义务密切相关的法律、法规"]⟩
theorem rule_745bc3093c10_5 (e : Evidence) :
    confirmed check_745bc3093c10_5 e = true ↔ e.sameCase = true ∧ e.common check_745bc3093c10_5.head = .yes ∧
      (∃ s ∈ check_745bc3093c10_5.items, matched check_745bc3093c10_5 e s = true) ∧
      (requiresAll check_745bc3093c10_5.mode = true → ∀ s ∈ check_745bc3093c10_5.items, accounted check_745bc3093c10_5 e s = true) :=
  confirmed_iff check_745bc3093c10_5 e
set_option maxRecDepth 4096 in
example : tests check_745bc3093c10_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第六条（节选）　法制宣传教育的主要任务：（一）普及宪法和有关法律、法规的基本知识，引导公民依法行使公民权利、履行公民义务；（二）增强担任各级领导职务的国家工作人员的法律意识和法制观念，提高依法决策、依法管理和依法行政的水平；（三）提高行政机关、司法机关工作人员的法律素质，使其做到依法行政，公正司法，自觉维护法制的统一与权威，保护公民、法人和其他组织的合法权益；（四）加强青少年的法律常识教育，增强青少年的法制观念；（五）引导企业经营管理人员学习与本行业有关的法律法规，增强依法经营管理的自觉性。
职责清单中适用项目的记录
-/
def check_745bc3093c10_6 : Rule :=
  ⟨"法制宣传教育的主要任务：", .role, ["普及宪法和有关法律、法规的基本知识，引导公民依法行使公民权利、履行公民义务", "增强担任各级领导职务的国家工作人员的法律意识和法制观念，提高依法决策、依法管理和依法行政的水平", "提高行政机关、司法机关工作人员的法律素质，使其做到依法行政，公正司法，自觉维护法制的统一与权威，保护公民、法人和其他组织的合法权益", "加强青少年的法律常识教育，增强青少年的法制观念", "引导企业经营管理人员学习与本行业有关的法律法规，增强依法经营管理的自觉性"]⟩
theorem rule_745bc3093c10_6 (e : Evidence) :
    confirmed check_745bc3093c10_6 e = true ↔ e.sameCase = true ∧ e.common check_745bc3093c10_6.head = .yes ∧
      (∃ s ∈ check_745bc3093c10_6.items, matched check_745bc3093c10_6 e s = true) ∧
      (requiresAll check_745bc3093c10_6.mode = true → ∀ s ∈ check_745bc3093c10_6.items, accounted check_745bc3093c10_6 e s = true) :=
  confirmed_iff check_745bc3093c10_6 e
set_option maxRecDepth 4096 in
example : tests check_745bc3093c10_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十四条（节选）　燃气管道设施保护范围为：（一）低压管道管壁外缘两侧0.5米范围内区域；（二）中压管道管壁外缘两侧0.75米范围内区域；（三）次高压管道管壁外缘两侧2米范围内区域；（四）高压管道管壁外缘两侧5米范围内区域。
列举事项的分项归属
-/
def check_615ac503356b_34 : Rule :=
  ⟨"燃气管道设施保护范围为：", .candidate, ["低压管道管壁外缘两侧0.5米范围内区域", "中压管道管壁外缘两侧0.75米范围内区域", "次高压管道管壁外缘两侧2米范围内区域", "高压管道管壁外缘两侧5米范围内区域"]⟩
theorem rule_615ac503356b_34 (e : Evidence) :
    confirmed check_615ac503356b_34 e = true ↔ e.sameCase = true ∧ e.common check_615ac503356b_34.head = .yes ∧
      (∃ s ∈ check_615ac503356b_34.items, matched check_615ac503356b_34 e s = true) ∧
      (requiresAll check_615ac503356b_34.mode = true → ∀ s ∈ check_615ac503356b_34.items, accounted check_615ac503356b_34 e s = true) :=
  confirmed_iff check_615ac503356b_34 e
set_option maxRecDepth 4096 in
example : tests check_615ac503356b_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

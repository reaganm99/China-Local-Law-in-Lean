import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十六条（节选）　村民委员会可以依法召集村民会议，将下列事项纳入村规民约：（一）村容村貌、生活垃圾、厕所粪污、生活污水、农业废弃物治理的行为规范；（二）庭院内外环境卫生治理的行为规范；（三）乡村建设、乡村治理的相关规范；（四）保洁、垃圾清运、厕所粪污和生活污水治理等费用的筹集和使用；（五）其他与农牧区人居环境治理有关的事项。
列举事项的分项归属
-/
def check_03f029b654ac_16 : Rule :=
  ⟨"村民委员会可以依法召集村民会议，将下列事项纳入村规民约：", .candidate, ["村容村貌、生活垃圾、厕所粪污、生活污水、农业废弃物治理的行为规范", "庭院内外环境卫生治理的行为规范", "乡村建设、乡村治理的相关规范", "保洁、垃圾清运、厕所粪污和生活污水治理等费用的筹集和使用", "其他与农牧区人居环境治理有关的事项"]⟩
theorem rule_03f029b654ac_16 (e : Evidence) :
    confirmed check_03f029b654ac_16 e = true ↔ e.sameCase = true ∧ e.common check_03f029b654ac_16.head = .yes ∧
      (∃ s ∈ check_03f029b654ac_16.items, matched check_03f029b654ac_16 e s = true) ∧
      (requiresAll check_03f029b654ac_16.mode = true → ∀ s ∈ check_03f029b654ac_16.items, accounted check_03f029b654ac_16 e s = true) :=
  confirmed_iff check_03f029b654ac_16 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第二十六条（节选）　任何单位和个人不得实施下列行为：（一）未在指定的地点分类投放垃圾；（二）随意堆放、抛撒、倾倒、填埋或者焚烧垃圾；（三）在运输过程中丢弃、扬撒、遗漏垃圾；（四）损坏、侵占垃圾收集、运输设施和场所，或者擅自关闭、闲置、拆除垃圾处置设施和场所；（五）向河道、湖泊、水库、沟渠等直接排放粪便、污水以及倾倒垃圾和其他废弃物；（六）向公共场所、村庄街道倾倒生活污水；（七）损毁污水管网或者处理设施，向其倾倒生活垃圾、建筑垃圾等废弃物；（八）法律法规规定的其他行为。
列举禁令的行为命中
-/
def check_03f029b654ac_26 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .prohibited, ["未在指定的地点分类投放垃圾", "随意堆放、抛撒、倾倒、填埋或者焚烧垃圾", "在运输过程中丢弃、扬撒、遗漏垃圾", "损坏、侵占垃圾收集、运输设施和场所，或者擅自关闭、闲置、拆除垃圾处置设施和场所", "向河道、湖泊、水库、沟渠等直接排放粪便、污水以及倾倒垃圾和其他废弃物", "向公共场所、村庄街道倾倒生活污水", "损毁污水管网或者处理设施，向其倾倒生活垃圾、建筑垃圾等废弃物", "法律法规规定的其他行为"]⟩
theorem rule_03f029b654ac_26 (e : Evidence) :
    confirmed check_03f029b654ac_26 e = true ↔ e.sameCase = true ∧ e.common check_03f029b654ac_26.head = .yes ∧
      (∃ s ∈ check_03f029b654ac_26.items, matched check_03f029b654ac_26 e s = true) ∧
      (requiresAll check_03f029b654ac_26.mode = true → ∀ s ∈ check_03f029b654ac_26.items, accounted check_03f029b654ac_26 e s = true) :=
  confirmed_iff check_03f029b654ac_26 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第三十四条（节选）　村容村貌应当符合以下要求：（一）乡镇、村临街、道路建筑应当与周围景观环境协调一致，保持干净整洁；（二）加强集贸市场管理，合理设置垃圾收集容器，保持环境清洁；（三）施工现场应当封闭管理，安全围挡应当坚固美观；（四）设计新建农牧区道路，应当综合考虑防洪排水，确保行车、行人安全，同步建设各类管网和路灯等配套设施，或者预留空间。
逐项要求的履行记录
-/
def check_03f029b654ac_34 : Rule :=
  ⟨"村容村貌应当符合以下要求：", .duty, ["乡镇、村临街、道路建筑应当与周围景观环境协调一致，保持干净整洁", "加强集贸市场管理，合理设置垃圾收集容器，保持环境清洁", "施工现场应当封闭管理，安全围挡应当坚固美观", "设计新建农牧区道路，应当综合考虑防洪排水，确保行车、行人安全，同步建设各类管网和路灯等配套设施，或者预留空间"]⟩
theorem rule_03f029b654ac_34 (e : Evidence) :
    confirmed check_03f029b654ac_34 e = true ↔ e.sameCase = true ∧ e.common check_03f029b654ac_34.head = .yes ∧
      (∃ s ∈ check_03f029b654ac_34.items, matched check_03f029b654ac_34 e s = true) ∧
      (requiresAll check_03f029b654ac_34.mode = true → ∀ s ∈ check_03f029b654ac_34.items, accounted check_03f029b654ac_34 e s = true) :=
  confirmed_iff check_03f029b654ac_34 e
set_option maxRecDepth 4096 in
example : tests check_03f029b654ac_34 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十条（节选）　市、县人民政府、行委负责本辖区的城镇管理工作，履行下列职责：（一）统筹协调政府各部门、街道办事处和镇人民政府落实城镇管理责任，做好城镇管理工作；（二）组织开展辖区内城镇管理综合整治活动；（三）负责辖区内城镇管理监督考核工作；（四）其他应该由市、县人民政府、行委负责的城镇管理工作。
职责清单中适用项目的记录
-/
def check_0a398d4df8c8_10 : Rule :=
  ⟨"市、县人民政府、行委负责本辖区的城镇管理工作，履行下列职责：", .role, ["统筹协调政府各部门、街道办事处和镇人民政府落实城镇管理责任，做好城镇管理工作", "组织开展辖区内城镇管理综合整治活动", "负责辖区内城镇管理监督考核工作", "其他应该由市、县人民政府、行委负责的城镇管理工作"]⟩
theorem rule_0a398d4df8c8_10 (e : Evidence) :
    confirmed check_0a398d4df8c8_10 e = true ↔ e.sameCase = true ∧ e.common check_0a398d4df8c8_10.head = .yes ∧
      (∃ s ∈ check_0a398d4df8c8_10.items, matched check_0a398d4df8c8_10 e s = true) ∧
      (requiresAll check_0a398d4df8c8_10.mode = true → ∀ s ∈ check_0a398d4df8c8_10.items, accounted check_0a398d4df8c8_10 e s = true) :=
  confirmed_iff check_0a398d4df8c8_10 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282936256c08
原文节选
第十二条（节选）　镇人民政府、街道办事处履行下列职责：（一）负责落实辖区内城镇管理具体工作，协调处理城镇管理中的有关问题；（二）组织开展辖区内城镇管理日常整治活动；（三）指导居（村）民委员会开展城镇管理相关工作；（四）组织辖区内的单位参与城镇管理活动。
职责清单中适用项目的记录
-/
def check_0a398d4df8c8_12 : Rule :=
  ⟨"镇人民政府、街道办事处履行下列职责：", .role, ["负责落实辖区内城镇管理具体工作，协调处理城镇管理中的有关问题", "组织开展辖区内城镇管理日常整治活动", "指导居（村）民委员会开展城镇管理相关工作", "组织辖区内的单位参与城镇管理活动"]⟩
theorem rule_0a398d4df8c8_12 (e : Evidence) :
    confirmed check_0a398d4df8c8_12 e = true ↔ e.sameCase = true ∧ e.common check_0a398d4df8c8_12.head = .yes ∧
      (∃ s ∈ check_0a398d4df8c8_12.items, matched check_0a398d4df8c8_12 e s = true) ∧
      (requiresAll check_0a398d4df8c8_12.mode = true → ∀ s ∈ check_0a398d4df8c8_12.items, accounted check_0a398d4df8c8_12 e s = true) :=
  confirmed_iff check_0a398d4df8c8_12 e
set_option maxRecDepth 4096 in
example : tests check_0a398d4df8c8_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《海西蒙古族藏族自治州餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f12305192b43
原文节选
第十四条（节选）　餐厨垃圾处置单位应当遵守下列规定：（一）配备餐厨垃圾处置、贮存设施设备，并保证其运行良好；（二）严格按照国家和省有关标准，采取安全控制措施处置餐厨垃圾；（三）处置过程中产生的废水、废气、废渣等污染物应当符合环保标准，防止二次污染；（四）对每日收运、进出场站、处置的餐厨垃圾进行计量，定期向当地餐厨垃圾管理主管部门报送统计数据和报表；（五）法律、法规的其他规定。
逐项要求的履行记录
-/
def check_bbb4d94bbf9f_14 : Rule :=
  ⟨"餐厨垃圾处置单位应当遵守下列规定：", .duty, ["配备餐厨垃圾处置、贮存设施设备，并保证其运行良好", "严格按照国家和省有关标准，采取安全控制措施处置餐厨垃圾", "处置过程中产生的废水、废气、废渣等污染物应当符合环保标准，防止二次污染", "对每日收运、进出场站、处置的餐厨垃圾进行计量，定期向当地餐厨垃圾管理主管部门报送统计数据和报表", "法律、法规的其他规定"]⟩
theorem rule_bbb4d94bbf9f_14 (e : Evidence) :
    confirmed check_bbb4d94bbf9f_14 e = true ↔ e.sameCase = true ∧ e.common check_bbb4d94bbf9f_14.head = .yes ∧
      (∃ s ∈ check_bbb4d94bbf9f_14.items, matched check_bbb4d94bbf9f_14 e s = true) ∧
      (requiresAll check_bbb4d94bbf9f_14.mode = true → ∀ s ∈ check_bbb4d94bbf9f_14.items, accounted check_bbb4d94bbf9f_14 e s = true) :=
  confirmed_iff check_bbb4d94bbf9f_14 e
set_option maxRecDepth 4096 in
example : tests check_bbb4d94bbf9f_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement

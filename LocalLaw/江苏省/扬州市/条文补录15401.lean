import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第五十一条（节选）　本条例中下列用语的含义是：（一）“综合公园”是指具有较完善设施和绿化环境，适合公众开展各类户外活动的规模较大的公园；（二）“社区公园”是指为一定居住用地范围内的居民服务，具有良好设施和绿化环境的公园。
连续编号分项核对·列举事项的分项归属
-/
def check_8f2a63b7cb35_51 : Rule :=
  ⟨"本条例中下列用语的含义是：", .candidate, ["“综合公园”是指具有较完善设施和绿化环境，适合公众开展各类户外活动的规模较大的公园", "“社区公园”是指为一定居住用地范围内的居民服务，具有良好设施和绿化环境的公园"]⟩
theorem rule_8f2a63b7cb35_51 (e : Evidence) :
    confirmed check_8f2a63b7cb35_51 e = true ↔ e.sameCase = true ∧ e.common check_8f2a63b7cb35_51.head = .yes ∧
      (∃ s ∈ check_8f2a63b7cb35_51.items, matched check_8f2a63b7cb35_51 e s = true) ∧
      (requiresAll check_8f2a63b7cb35_51.mode = true → ∀ s ∈ check_8f2a63b7cb35_51.items, accounted check_8f2a63b7cb35_51 e s = true) :=
  confirmed_iff check_8f2a63b7cb35_51 e
set_option maxRecDepth 4096 in
example : tests check_8f2a63b7cb35_51 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第三十四条（节选）　下列事项，除本条例第二十二条规定的以外，常务委员会可以制定地方性法规：（一）为执行法律、行政法规和本省的地方性法规的规定，需要根据本行政区域的实际情况作具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律、行政法规的；（四）法律规定由常务委员会制定地方性法规的。
连续编号分项核对·列举事项的分项归属
-/
def check_3416fc61315e_34 : Rule :=
  ⟨"下列事项，除本条例第二十二条规定的以外，常务委员会可以制定地方性法规：", .candidate, ["为执行法律、行政法规和本省的地方性法规的规定，需要根据本行政区域的实际情况作具体规定的", "属于地方性事务需要制定地方性法规的", "《中华人民共和国立法法》第十一条所列只能制定法律的事项以外，国家尚未制定法律、行政法规的", "法律规定由常务委员会制定地方性法规的"]⟩
theorem rule_3416fc61315e_34 (e : Evidence) :
    confirmed check_3416fc61315e_34 e = true ↔ e.sameCase = true ∧ e.common check_3416fc61315e_34.head = .yes ∧
      (∃ s ∈ check_3416fc61315e_34.items, matched check_3416fc61315e_34 e s = true) ∧
      (requiresAll check_3416fc61315e_34.mode = true → ∀ s ∈ check_3416fc61315e_34.items, accounted check_3416fc61315e_34 e s = true) :=
  confirmed_iff check_3416fc61315e_34 e
set_option maxRecDepth 4096 in
example : tests check_3416fc61315e_34 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第二十条（节选）　市、县（市、区）人民政府应当采取下列措施，加强大运河河道及其支线水系的保护：（一）把大运河河道保护纳入河长制工作范围；（二）开展大运河河道水生态环境等基础情况调查工作，建立和完善河道档案，建立健全大运河水生态环境保护和监测评价体系，加强水污染防治；（三）推进大运河河道两岸标志性文化景观和岸堤防护林生态保护和修复，加强大运河沿线生态廊道建设；（四）加强大运河航运管理，避免船舶航行对大运河河岸以及古纤道、古桥梁等文化遗产的损毁。
连续编号分项核对·逐项要求的履行记录
-/
def check_cf5176a3d232_20 : Rule :=
  ⟨"市、县（市、区）人民政府应当采取下列措施，加强大运河河道及其支线水系的保护：", .duty, ["把大运河河道保护纳入河长制工作范围", "开展大运河河道水生态环境等基础情况调查工作，建立和完善河道档案，建立健全大运河水生态环境保护和监测评价体系，加强水污染防治", "推进大运河河道两岸标志性文化景观和岸堤防护林生态保护和修复，加强大运河沿线生态廊道建设", "加强大运河航运管理，避免船舶航行对大运河河岸以及古纤道、古桥梁等文化遗产的损毁"]⟩
theorem rule_cf5176a3d232_20 (e : Evidence) :
    confirmed check_cf5176a3d232_20 e = true ↔ e.sameCase = true ∧ e.common check_cf5176a3d232_20.head = .yes ∧
      (∃ s ∈ check_cf5176a3d232_20.items, matched check_cf5176a3d232_20 e s = true) ∧
      (requiresAll check_cf5176a3d232_20.mode = true → ∀ s ∈ check_cf5176a3d232_20.items, accounted check_cf5176a3d232_20 e s = true) :=
  confirmed_iff check_cf5176a3d232_20 e
set_option maxRecDepth 4096 in
example : tests check_cf5176a3d232_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十二条（节选）　具有本市户籍并居住在本市的居家老年人免费享有下列基本公共服务：（一）社区文化娱乐、体育健身、教育培训、健康咨询等服务；（二）家庭医生基本公共卫生签约服务和优先就诊、转诊服务；（三）六十五周岁以上老年人享有基本健康体检、建立健康档案、慢性病管理等服务；（四）八十周岁以上高龄老年人享有政府购买的生活照料服务、生活能力评估服务和意外伤害综合保险服务；（五）特殊困难老年人享有定期探访服务、生活能力评估服务、政府购买的生活照料服务，其中高龄、失能、重度残疾等老年人还享有居家适老化改造服务；（六）市、县（市、区）人民政府规定的其他居家养老基本公共服务。
连续编号分项核对·列举事项的分项归属
-/
def check_4c8ef561e37f_12 : Rule :=
  ⟨"具有本市户籍并居住在本市的居家老年人免费享有下列基本公共服务：", .candidate, ["社区文化娱乐、体育健身、教育培训、健康咨询等服务", "家庭医生基本公共卫生签约服务和优先就诊、转诊服务", "六十五周岁以上老年人享有基本健康体检、建立健康档案、慢性病管理等服务", "八十周岁以上高龄老年人享有政府购买的生活照料服务、生活能力评估服务和意外伤害综合保险服务", "特殊困难老年人享有定期探访服务、生活能力评估服务、政府购买的生活照料服务，其中高龄、失能、重度残疾等老年人还享有居家适老化改造服务", "市、县（市、区）人民政府规定的其他居家养老基本公共服务"]⟩
theorem rule_4c8ef561e37f_12 (e : Evidence) :
    confirmed check_4c8ef561e37f_12 e = true ↔ e.sameCase = true ∧ e.common check_4c8ef561e37f_12.head = .yes ∧
      (∃ s ∈ check_4c8ef561e37f_12.items, matched check_4c8ef561e37f_12 e s = true) ∧
      (requiresAll check_4c8ef561e37f_12.mode = true → ∀ s ∈ check_4c8ef561e37f_12.items, accounted check_4c8ef561e37f_12 e s = true) :=
  confirmed_iff check_4c8ef561e37f_12 e
set_option maxRecDepth 4096 in
example : tests check_4c8ef561e37f_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第十二条（节选）　下列区域为畜禽养殖禁止区域：（一）饮用水水源保护区、风景名胜区；（二）自然保护区的核心区和缓冲区；（三）城镇居民区、文化教育科学研究区等人口集中区域；（四）法律、法规规定的其他禁止养殖区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_71acaa7a4db3_12 : Rule :=
  ⟨"下列区域为畜禽养殖禁止区域：", .prohibited, ["饮用水水源保护区、风景名胜区", "自然保护区的核心区和缓冲区", "城镇居民区、文化教育科学研究区等人口集中区域", "法律、法规规定的其他禁止养殖区域"]⟩
theorem rule_71acaa7a4db3_12 (e : Evidence) :
    confirmed check_71acaa7a4db3_12 e = true ↔ e.sameCase = true ∧ e.common check_71acaa7a4db3_12.head = .yes ∧
      (∃ s ∈ check_71acaa7a4db3_12.items, matched check_71acaa7a4db3_12 e s = true) ∧
      (requiresAll check_71acaa7a4db3_12.mode = true → ∀ s ∈ check_71acaa7a4db3_12.items, accounted check_71acaa7a4db3_12 e s = true) :=
  confirmed_iff check_71acaa7a4db3_12 e
set_option maxRecDepth 4096 in
example : tests check_71acaa7a4db3_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十六条（节选）　在风景名胜区内进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案，并遵守下列规定：（一）严格按照批准的位置和设计进行施工；（二）施工现场在设置防护围挡时应当注重与周边风貌相协调，不得破坏景观、妨碍游览；（三）施工过程中，采取有效措施保护好周围景物、水体、林草植被、野生动物资源和地形地貌；（四）施工结束后，及时清理场地，恢复环境原貌。
连续编号分项核对·逐项要求的履行记录
-/
def check_d20a6d265fb1_16 : Rule :=
  ⟨"在风景名胜区内进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案，并遵守下列规定：", .duty, ["严格按照批准的位置和设计进行施工", "施工现场在设置防护围挡时应当注重与周边风貌相协调，不得破坏景观、妨碍游览", "施工过程中，采取有效措施保护好周围景物、水体、林草植被、野生动物资源和地形地貌", "施工结束后，及时清理场地，恢复环境原貌"]⟩
theorem rule_d20a6d265fb1_16 (e : Evidence) :
    confirmed check_d20a6d265fb1_16 e = true ↔ e.sameCase = true ∧ e.common check_d20a6d265fb1_16.head = .yes ∧
      (∃ s ∈ check_d20a6d265fb1_16.items, matched check_d20a6d265fb1_16 e s = true) ∧
      (requiresAll check_d20a6d265fb1_16.mode = true → ∀ s ∈ check_d20a6d265fb1_16.items, accounted check_d20a6d265fb1_16 e s = true) :=
  confirmed_iff check_d20a6d265fb1_16 e
set_option maxRecDepth 4096 in
example : tests check_d20a6d265fb1_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement

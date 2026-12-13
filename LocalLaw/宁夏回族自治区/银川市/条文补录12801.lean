import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十三条（节选）　法规有以下情况之一的，由常务委员会解释：(一)法规的规定需要进一步明确具体含义的;(二)法规制定后出现新的情况，需要明确适用法规依据的。
择一事由的触发
-/
def check_008ac7551bd8_23 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会解释：", .reason, ["法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的"]⟩
theorem rule_008ac7551bd8_23 (e : Evidence) :
    confirmed check_008ac7551bd8_23 e = true ↔ e.sameCase = true ∧ e.common check_008ac7551bd8_23.head = .yes ∧
      (∃ s ∈ check_008ac7551bd8_23.items, matched check_008ac7551bd8_23 e s = true) ∧
      (requiresAll check_008ac7551bd8_23.mode = true → ∀ s ∈ check_008ac7551bd8_23.items, accounted check_008ac7551bd8_23 e s = true) :=
  confirmed_iff check_008ac7551bd8_23 e
set_option maxRecDepth 4096 in
example : tests check_008ac7551bd8_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第五条（节选）　下列重大事项，应当向市人大常委会报告，市人大常委会审议提出意见和建议，根据需要可以作出决议、决定：（一）本市上半年国民经济和社会发展计划执行情况；（二）市本级预算执行情况和财政收支审计情况；（三）市人民政府和社会资本合作总投资6亿元以上的基础设施项目、5亿元以上的生态环保项目、4亿元以上的社会事业项目；（四）环境状况和环境保护目标完成情况；（五）水资源保护利用情况；（六）市级和市级以上重点风景名胜区、历史文物古迹和自然保护区，永久性绿地、主要河流水系、重要湖泊湿地、国家级公园等保护规划的实施情况；（七）市人民政府、市中级人民法院和市人民检察院认为需要报告的其他重大事项；（八）法律、法规规定应当向市人大常委会报告的其他重大事项。
列举事项的分项归属
-/
def check_65b9e3a65d68_5 : Rule :=
  ⟨"下列重大事项，应当向市人大常委会报告，市人大常委会审议提出意见和建议，根据需要可以作出决议、决定：", .candidate, ["本市上半年国民经济和社会发展计划执行情况", "市本级预算执行情况和财政收支审计情况", "市人民政府和社会资本合作总投资6亿元以上的基础设施项目、5亿元以上的生态环保项目、4亿元以上的社会事业项目", "环境状况和环境保护目标完成情况", "水资源保护利用情况", "市级和市级以上重点风景名胜区、历史文物古迹和自然保护区，永久性绿地、主要河流水系、重要湖泊湿地、国家级公园等保护规划的实施情况", "市人民政府、市中级人民法院和市人民检察院认为需要报告的其他重大事项", "法律、法规规定应当向市人大常委会报告的其他重大事项"]⟩
theorem rule_65b9e3a65d68_5 (e : Evidence) :
    confirmed check_65b9e3a65d68_5 e = true ↔ e.sameCase = true ∧ e.common check_65b9e3a65d68_5.head = .yes ∧
      (∃ s ∈ check_65b9e3a65d68_5.items, matched check_65b9e3a65d68_5 e s = true) ∧
      (requiresAll check_65b9e3a65d68_5.mode = true → ∀ s ∈ check_65b9e3a65d68_5.items, accounted check_65b9e3a65d68_5 e s = true) :=
  confirmed_iff check_65b9e3a65d68_5 e
set_option maxRecDepth 4096 in
example : tests check_65b9e3a65d68_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第十七条（节选）　劳动保障监察的内容：（一）用人单位内部劳动保障制度的建立和执行情况；（二）招收、使用劳动者情况；（三）劳动合同、集体合同的订立、履行情况；（四）向劳动者违法收取或者变相收取费用、抵押物（含有关证件）的情况；（五）劳动者工作时间和休息休假情况；（六）支付劳动者工资报酬和最低工资标准执行情况；（七）社会保险费申报、缴纳情况；（八）遵守女职工、未成年工特殊劳动保护权益的情况；（九）遵守安置残疾人就业、保障残疾人权益的情况；（十）劳动中介与服务机构遵守法律、法规的情况；（十一）用人单位和劳动者使用人力资源和社会保障主管部门所发证件的情况；（十二）法律法规规定的其他情况。
列举事项的分项归属
-/
def check_c4e0bfa237bb_17 : Rule :=
  ⟨"劳动保障监察的内容：", .candidate, ["用人单位内部劳动保障制度的建立和执行情况", "招收、使用劳动者情况", "劳动合同、集体合同的订立、履行情况", "向劳动者违法收取或者变相收取费用、抵押物（含有关证件）的情况", "劳动者工作时间和休息休假情况", "支付劳动者工资报酬和最低工资标准执行情况", "社会保险费申报、缴纳情况", "遵守女职工、未成年工特殊劳动保护权益的情况", "遵守安置残疾人就业、保障残疾人权益的情况", "劳动中介与服务机构遵守法律、法规的情况", "用人单位和劳动者使用人力资源和社会保障主管部门所发证件的情况", "法律法规规定的其他情况"]⟩
theorem rule_c4e0bfa237bb_17 (e : Evidence) :
    confirmed check_c4e0bfa237bb_17 e = true ↔ e.sameCase = true ∧ e.common check_c4e0bfa237bb_17.head = .yes ∧
      (∃ s ∈ check_c4e0bfa237bb_17.items, matched check_c4e0bfa237bb_17 e s = true) ∧
      (requiresAll check_c4e0bfa237bb_17.mode = true → ∀ s ∈ check_c4e0bfa237bb_17.items, accounted check_c4e0bfa237bb_17 e s = true) :=
  confirmed_iff check_c4e0bfa237bb_17 e
set_option maxRecDepth 4096 in
example : tests check_c4e0bfa237bb_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十条（节选）　城市市容和环境卫生责任区的责任标准为：（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹、杂草，无渣土、积雪；（三）保持环境卫生设施整洁、完好。
列举事项的分项归属
-/
def check_0375b653bad7_10 : Rule :=
  ⟨"城市市容和环境卫生责任区的责任标准为：", .candidate, ["保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放等行为", "保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹、杂草，无渣土、积雪", "保持环境卫生设施整洁、完好"]⟩
theorem rule_0375b653bad7_10 (e : Evidence) :
    confirmed check_0375b653bad7_10 e = true ↔ e.sameCase = true ∧ e.common check_0375b653bad7_10.head = .yes ∧
      (∃ s ∈ check_0375b653bad7_10.items, matched check_0375b653bad7_10 e s = true) ∧
      (requiresAll check_0375b653bad7_10.mode = true → ∀ s ∈ check_0375b653bad7_10.items, accounted check_0375b653bad7_10 e s = true) :=
  confirmed_iff check_0375b653bad7_10 e
set_option maxRecDepth 4096 in
example : tests check_0375b653bad7_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
原文节选
第十八条（节选）　下列区域不得建设建筑垃圾消纳场：（一）饮用水水源保护区；（二）洪泛区、泄洪道及周边区域；（三）法律、法规规定的其他区域。
列举禁令的行为命中
-/
def check_254ddd4837d0_18 : Rule :=
  ⟨"下列区域不得建设建筑垃圾消纳场：", .prohibited, ["饮用水水源保护区", "洪泛区、泄洪道及周边区域", "法律、法规规定的其他区域"]⟩
theorem rule_254ddd4837d0_18 (e : Evidence) :
    confirmed check_254ddd4837d0_18 e = true ↔ e.sameCase = true ∧ e.common check_254ddd4837d0_18.head = .yes ∧
      (∃ s ∈ check_254ddd4837d0_18.items, matched check_254ddd4837d0_18 e s = true) ∧
      (requiresAll check_254ddd4837d0_18.mode = true → ∀ s ∈ check_254ddd4837d0_18.items, accounted check_254ddd4837d0_18 e s = true) :=
  confirmed_iff check_254ddd4837d0_18 e
set_option maxRecDepth 4096 in
example : tests check_254ddd4837d0_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

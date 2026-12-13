import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十二条（节选）　发展和改革部门负责农业投资的下列管理和监督工作：（一）会同有关部门编制农业投资规划和年度投资计划；（二）审批或审查上报农业基本建设投资项目；（三）监督检查农业基本建设投资的使用情况。
列举事项的分项归属
-/
def check_d4abce5eb44e_22 : Rule :=
  ⟨"发展和改革部门负责农业投资的下列管理和监督工作：", .candidate, ["会同有关部门编制农业投资规划和年度投资计划", "审批或审查上报农业基本建设投资项目", "监督检查农业基本建设投资的使用情况"]⟩
theorem rule_d4abce5eb44e_22 (e : Evidence) :
    confirmed check_d4abce5eb44e_22 e = true ↔ e.sameCase = true ∧ e.common check_d4abce5eb44e_22.head = .yes ∧
      (∃ s ∈ check_d4abce5eb44e_22.items, matched check_d4abce5eb44e_22 e s = true) ∧
      (requiresAll check_d4abce5eb44e_22.mode = true → ∀ s ∈ check_d4abce5eb44e_22.items, accounted check_d4abce5eb44e_22 e s = true) :=
  confirmed_iff check_d4abce5eb44e_22 e
set_option maxRecDepth 4096 in
example : tests check_d4abce5eb44e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十四条（节选）　科技部门负责农业科技投资的下列管理和监督工作：（一）编制技术研究与开发费用中用于农业部分的计划；（二）会同农业、林业、畜牧、水务、气象等部门审批财政投入的重要农业科技投资项目；（三）监督检查技术研究与开发费用中用于农业科技投资的管理使用情况。
列举事项的分项归属
-/
def check_d4abce5eb44e_24 : Rule :=
  ⟨"科技部门负责农业科技投资的下列管理和监督工作：", .candidate, ["编制技术研究与开发费用中用于农业部分的计划", "会同农业、林业、畜牧、水务、气象等部门审批财政投入的重要农业科技投资项目", "监督检查技术研究与开发费用中用于农业科技投资的管理使用情况"]⟩
theorem rule_d4abce5eb44e_24 (e : Evidence) :
    confirmed check_d4abce5eb44e_24 e = true ↔ e.sameCase = true ∧ e.common check_d4abce5eb44e_24.head = .yes ∧
      (∃ s ∈ check_d4abce5eb44e_24.items, matched check_d4abce5eb44e_24 e s = true) ∧
      (requiresAll check_d4abce5eb44e_24.mode = true → ∀ s ∈ check_d4abce5eb44e_24.items, accounted check_d4abce5eb44e_24 e s = true) :=
  confirmed_iff check_d4abce5eb44e_24 e
set_option maxRecDepth 4096 in
example : tests check_d4abce5eb44e_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第二十六条（节选）　民主理财组织对本单位的下列财务活动进行监督：（一）财务制度和财经纪律的执行情况；（二）财务计划和收益分配方案的实施情况；（三）重要的财务收支项目的实施情况；（四）专用基金的提取与使用情况；（五）承包合同及其他经济合同的履行情况；（六）现金、存款、固定资产、产品物资的库存情况；（七）其他重要的财务活动。
列举事项的分项归属
-/
def check_ca8aee5d1914_26 : Rule :=
  ⟨"民主理财组织对本单位的下列财务活动进行监督：", .candidate, ["财务制度和财经纪律的执行情况", "财务计划和收益分配方案的实施情况", "重要的财务收支项目的实施情况", "专用基金的提取与使用情况", "承包合同及其他经济合同的履行情况", "现金、存款、固定资产、产品物资的库存情况", "其他重要的财务活动"]⟩
theorem rule_ca8aee5d1914_26 (e : Evidence) :
    confirmed check_ca8aee5d1914_26 e = true ↔ e.sameCase = true ∧ e.common check_ca8aee5d1914_26.head = .yes ∧
      (∃ s ∈ check_ca8aee5d1914_26.items, matched check_ca8aee5d1914_26 e s = true) ∧
      (requiresAll check_ca8aee5d1914_26.mode = true → ∀ s ∈ check_ca8aee5d1914_26.items, accounted check_ca8aee5d1914_26 e s = true) :=
  confirmed_iff check_ca8aee5d1914_26 e
set_option maxRecDepth 4096 in
example : tests check_ca8aee5d1914_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第三十条（节选）　农村财务审计的范围：（一）农业综合开发资金、扶贫资金、土地补偿费、安置补助费等专项资金的使用及决算情况；（二）农业税附加、财政补贴资金、公益事业专项资金、村组企业上交资金和承包金、租金等收入及使用情况；（三）村、组负责人和财会人员的离任经济责任；（四）财务管理制度的建立及执行情况；（五）资产、负债和损益情况及其相关经济活动；（六）集体资产的验证和使用管理情况；（七）按规定需要审计的其他事项。
列举事项的分项归属
-/
def check_ca8aee5d1914_30 : Rule :=
  ⟨"农村财务审计的范围：", .candidate, ["农业综合开发资金、扶贫资金、土地补偿费、安置补助费等专项资金的使用及决算情况", "农业税附加、财政补贴资金、公益事业专项资金、村组企业上交资金和承包金、租金等收入及使用情况", "村、组负责人和财会人员的离任经济责任", "财务管理制度的建立及执行情况", "资产、负债和损益情况及其相关经济活动", "集体资产的验证和使用管理情况", "按规定需要审计的其他事项"]⟩
theorem rule_ca8aee5d1914_30 (e : Evidence) :
    confirmed check_ca8aee5d1914_30 e = true ↔ e.sameCase = true ∧ e.common check_ca8aee5d1914_30.head = .yes ∧
      (∃ s ∈ check_ca8aee5d1914_30.items, matched check_ca8aee5d1914_30 e s = true) ∧
      (requiresAll check_ca8aee5d1914_30.mode = true → ∀ s ∈ check_ca8aee5d1914_30.items, accounted check_ca8aee5d1914_30 e s = true) :=
  confirmed_iff check_ca8aee5d1914_30 e
set_option maxRecDepth 4096 in
example : tests check_ca8aee5d1914_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会审议地方性法规案、法制委员会统一审议地方性法规案，主要就下列内容进行审议：（一）是否同上位法相抵触；（二）是否和本市的地方性法规相衔接；（三）是否符合本市具体情况和实际需要；（四）规定公民、法人和其他组织的权利和义务、国家机关的权力和责任是否科学合理；（五）是否具有可行性和可操作性；（六）地方性法规草案体例、结构、用语等是否符合立法技术规范。
列举事项的分项归属
-/
def check_c00845561029_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会审议地方性法规案、法制委员会统一审议地方性法规案，主要就下列内容进行审议：", .candidate, ["是否同上位法相抵触", "是否和本市的地方性法规相衔接", "是否符合本市具体情况和实际需要", "规定公民、法人和其他组织的权利和义务、国家机关的权力和责任是否科学合理", "是否具有可行性和可操作性", "地方性法规草案体例、结构、用语等是否符合立法技术规范"]⟩
theorem rule_c00845561029_52 (e : Evidence) :
    confirmed check_c00845561029_52 e = true ↔ e.sameCase = true ∧ e.common check_c00845561029_52.head = .yes ∧
      (∃ s ∈ check_c00845561029_52.items, matched check_c00845561029_52 e s = true) ∧
      (requiresAll check_c00845561029_52.mode = true → ∀ s ∈ check_c00845561029_52.items, accounted check_c00845561029_52 e s = true) :=
  confirmed_iff check_c00845561029_52 e
set_option maxRecDepth 4096 in
example : tests check_c00845561029_52 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十六条（节选）　对下列大树实行重点保护，非因自然枯死、达到更新期或者重大建设工程项目所必须的，不得砍伐、移植：（一）法桐胸径四十厘米以上的；（二）泡桐、梧桐、杨树，胸径六十厘米以上的；（三）常绿树种胸径三十厘米以上的；（四）其他树种胸径五十厘米以上的。
列举禁令的行为命中
-/
def check_69f5f8104f3f_36 : Rule :=
  ⟨"对下列大树实行重点保护，非因自然枯死、达到更新期或者重大建设工程项目所必须的，不得砍伐、移植：", .prohibited, ["法桐胸径四十厘米以上的", "泡桐、梧桐、杨树，胸径六十厘米以上的", "常绿树种胸径三十厘米以上的", "其他树种胸径五十厘米以上的"]⟩
theorem rule_69f5f8104f3f_36 (e : Evidence) :
    confirmed check_69f5f8104f3f_36 e = true ↔ e.sameCase = true ∧ e.common check_69f5f8104f3f_36.head = .yes ∧
      (∃ s ∈ check_69f5f8104f3f_36.items, matched check_69f5f8104f3f_36 e s = true) ∧
      (requiresAll check_69f5f8104f3f_36.mode = true → ∀ s ∈ check_69f5f8104f3f_36.items, accounted check_69f5f8104f3f_36 e s = true) :=
  confirmed_iff check_69f5f8104f3f_36 e
set_option maxRecDepth 4096 in
example : tests check_69f5f8104f3f_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第二十二条（节选）　下列房地产可以设定抵押：（一）已取得房屋所有权证的房屋；（二）承购人对已经预购的商品房；（三）符合国家规定的在建房地产工程。
列举事项的分项归属
-/
def check_1f60d6f30c91_22 : Rule :=
  ⟨"下列房地产可以设定抵押：", .candidate, ["已取得房屋所有权证的房屋", "承购人对已经预购的商品房", "符合国家规定的在建房地产工程"]⟩
theorem rule_1f60d6f30c91_22 (e : Evidence) :
    confirmed check_1f60d6f30c91_22 e = true ↔ e.sameCase = true ∧ e.common check_1f60d6f30c91_22.head = .yes ∧
      (∃ s ∈ check_1f60d6f30c91_22.items, matched check_1f60d6f30c91_22 e s = true) ∧
      (requiresAll check_1f60d6f30c91_22.mode = true → ∀ s ∈ check_1f60d6f30c91_22.items, accounted check_1f60d6f30c91_22 e s = true) :=
  confirmed_iff check_1f60d6f30c91_22 e
set_option maxRecDepth 4096 in
example : tests check_1f60d6f30c91_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第八条（节选）　建设工程依法实行招标发包的，招标人不得以下列不合理的条件限制、排斥潜在投标人或者投标人:（一）要求投标人缴纳超出国家规定标准投标保证金的；（二）要求投标人的资质、资格、技术、商务条件等超出工程项目实际需要的；（三）要求投标人出具与合同履行无关证明材料的；（四）按照某一个或者特定几个投标人的资质、规模、业绩等条件编制招标文件的；（五）法律、法规规定的其他情形。
列举禁令的行为命中
-/
def check_3cff60a6dfe5_8 : Rule :=
  ⟨"建设工程依法实行招标发包的，招标人不得以下列不合理的条件限制、排斥潜在投标人或者投标人:", .prohibited, ["要求投标人缴纳超出国家规定标准投标保证金的", "要求投标人的资质、资格、技术、商务条件等超出工程项目实际需要的", "要求投标人出具与合同履行无关证明材料的", "按照某一个或者特定几个投标人的资质、规模、业绩等条件编制招标文件的", "法律、法规规定的其他情形"]⟩
theorem rule_3cff60a6dfe5_8 (e : Evidence) :
    confirmed check_3cff60a6dfe5_8 e = true ↔ e.sameCase = true ∧ e.common check_3cff60a6dfe5_8.head = .yes ∧
      (∃ s ∈ check_3cff60a6dfe5_8.items, matched check_3cff60a6dfe5_8 e s = true) ∧
      (requiresAll check_3cff60a6dfe5_8.mode = true → ∀ s ∈ check_3cff60a6dfe5_8.items, accounted check_3cff60a6dfe5_8 e s = true) :=
  confirmed_iff check_3cff60a6dfe5_8 e
set_option maxRecDepth 4096 in
example : tests check_3cff60a6dfe5_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第十条（节选）　科普工作应针对普及对象确定重点普及内容：（一）对青少年开展的科普活动，应当注重培养其对科学技术的兴趣和爱好，增强其观察能力、思维能力、实践能力和创造能力，使其树立正确的科学观、人生观和世界观；（二）对农民和工人开展的科普活动，主要是传播先进实用技术知识，提高生产技能和技术创新能力，宣传科学思想，增强识别反科学、伪科学和破除迷信的能力；（三）对国家机关工作人员和企事业单位管理人员，应当帮助其了解科技发展动态，增强科技意识，提高科学管理能力和科学决策能力。
列举事项的分项归属
-/
def check_0ed205d25778_10 : Rule :=
  ⟨"科普工作应针对普及对象确定重点普及内容：", .candidate, ["对青少年开展的科普活动，应当注重培养其对科学技术的兴趣和爱好，增强其观察能力、思维能力、实践能力和创造能力，使其树立正确的科学观、人生观和世界观", "对农民和工人开展的科普活动，主要是传播先进实用技术知识，提高生产技能和技术创新能力，宣传科学思想，增强识别反科学、伪科学和破除迷信的能力", "对国家机关工作人员和企事业单位管理人员，应当帮助其了解科技发展动态，增强科技意识，提高科学管理能力和科学决策能力"]⟩
theorem rule_0ed205d25778_10 (e : Evidence) :
    confirmed check_0ed205d25778_10 e = true ↔ e.sameCase = true ∧ e.common check_0ed205d25778_10.head = .yes ∧
      (∃ s ∈ check_0ed205d25778_10.items, matched check_0ed205d25778_10 e s = true) ∧
      (requiresAll check_0ed205d25778_10.mode = true → ∀ s ∈ check_0ed205d25778_10.items, accounted check_0ed205d25778_10 e s = true) :=
  confirmed_iff check_0ed205d25778_10 e
set_option maxRecDepth 4096 in
example : tests check_0ed205d25778_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第八条（节选）　下列人员不得担任集会、游行、示威的负责人：（一）未年满十八周岁和虽已年满十八周岁，但不具有完全行为能力的；（二）被依法限制人身自由的。
列举禁令的行为命中
-/
def check_7acf1d803c0b_8 : Rule :=
  ⟨"下列人员不得担任集会、游行、示威的负责人：", .prohibited, ["未年满十八周岁和虽已年满十八周岁，但不具有完全行为能力的", "被依法限制人身自由的"]⟩
theorem rule_7acf1d803c0b_8 (e : Evidence) :
    confirmed check_7acf1d803c0b_8 e = true ↔ e.sameCase = true ∧ e.common check_7acf1d803c0b_8.head = .yes ∧
      (∃ s ∈ check_7acf1d803c0b_8.items, matched check_7acf1d803c0b_8 e s = true) ∧
      (requiresAll check_7acf1d803c0b_8.mode = true → ∀ s ∈ check_7acf1d803c0b_8.items, accounted check_7acf1d803c0b_8 e s = true) :=
  confirmed_iff check_7acf1d803c0b_8 e
set_option maxRecDepth 4096 in
example : tests check_7acf1d803c0b_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

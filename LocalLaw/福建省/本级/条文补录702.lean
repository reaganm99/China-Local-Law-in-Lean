import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五十五条（节选）　县级以上地方人民政府应当合理配置特殊教育资源，落实特殊学校建设标准和残疾学生生均公用经费拨款标准，全面实施残疾未成年人从学前教育至高中阶段免费教育，并根据当地经济社会发展水平，逐步提高特殊教育经费投入。
县级以上职责
-/
def check_db4030f7699c_55 : Rule := ⟨.countyUp, "县级以上地方人民政府", "合理配置特殊教育资源，落实特殊学校建设标准和残疾学生生均公用经费拨款标准，全面实施残疾未成年人从学前教育至高中阶段免费教育，并根据当地经济社会发展水平，逐步提高特殊教育经费投入", false⟩
theorem rule_db4030f7699c_55 (xs : List Entry) :
    review check_db4030f7699c_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db4030f7699c_55 x :=
  witness _ _
example : tests check_db4030f7699c_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五十八条（节选）　县级以上地方人民政府应当整合未成年人保护服务热线和服务平台资源，推动服务热线品牌建设，及时受理、转介侵犯未成年人合法权益的投诉、举报，为未成年人保护提供咨询和帮助。
县级以上职责
-/
def check_db4030f7699c_58 : Rule := ⟨.countyUp, "县级以上地方人民政府", "整合未成年人保护服务热线和服务平台资源，推动服务热线品牌建设，及时受理、转介侵犯未成年人合法权益的投诉、举报，为未成年人保护提供咨询和帮助", false⟩
theorem rule_db4030f7699c_58 (xs : List Entry) :
    review check_db4030f7699c_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db4030f7699c_58 x :=
  witness _ _
example : tests check_db4030f7699c_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十四条（节选）　任何单位和个人不得压制、打击、报复、陷害投诉人。
普遍禁止
-/
def check_711703063382_34 : Rule := ⟨.publicActors, "任何单位和个人", "压制、打击、报复、陷害投诉人", true⟩
theorem rule_711703063382_34 (xs : List Entry) :
    review check_711703063382_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_711703063382_34 x :=
  witness _ _
example : tests check_711703063382_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十五条（节选）　任何单位和个人都必须自觉遵守村镇基础设施管理的有关规定，保证村镇基础设施的正常使用。
普遍义务
-/
def check_75a7ddc08d4e_25 : Rule := ⟨.publicActors, "任何单位和个人都", "自觉遵守村镇基础设施管理的有关规定，保证村镇基础设施的正常使用", false⟩
theorem rule_75a7ddc08d4e_25 (xs : List Entry) :
    review check_75a7ddc08d4e_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75a7ddc08d4e_25 x :=
  witness _ _
example : tests check_75a7ddc08d4e_25 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第二十八条（节选）　各级人民政府村镇建设主管部门应当加强村镇房屋产权产籍、买卖、租赁、抵押的管理，建立健全村镇房屋档案管理工作制度，具体办法参照城镇房地产管理的有关规定执行。
各级职责
-/
def check_75a7ddc08d4e_28 : Rule := ⟨.localLevels, "各级人民政府村镇建设主管部门", "加强村镇房屋产权产籍、买卖、租赁、抵押的管理，建立健全村镇房屋档案管理工作制度，具体办法参照城镇房地产管理的有关规定执行", false⟩
theorem rule_75a7ddc08d4e_28 (xs : List Entry) :
    review check_75a7ddc08d4e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75a7ddc08d4e_28 x :=
  witness _ _
example : tests check_75a7ddc08d4e_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十八条（节选）　任何单位或者个人不得擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物。
普遍禁止
-/
def check_cdf282c000bd_38 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自捡拾、挖掘、采伐、出售、收购、存放、处理、加工和利用疫木及其剩余物", true⟩
theorem rule_cdf282c000bd_38 (xs : List Entry) :
    review check_cdf282c000bd_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdf282c000bd_38 x :=
  witness _ _
example : tests check_cdf282c000bd_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十二条（节选）　县级以上地方人民政府应当向共有林权权利人分别发放《中华人民共和国林权证》。
县级以上职责
-/
def check_b1c0ba6a5e92_12 : Rule := ⟨.countyUp, "县级以上地方人民政府", "向共有林权权利人分别发放《中华人民共和国林权证》", false⟩
theorem rule_b1c0ba6a5e92_12 (xs : List Entry) :
    review check_b1c0ba6a5e92_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1c0ba6a5e92_12 x :=
  witness _ _
example : tests check_b1c0ba6a5e92_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第三条（节选）　村（居）民委员会应当加强档案管理，做好档案的收集、整理、保管和利用工作。
村居委员会职责
-/
def check_e1e500a7f7be_3 : Rule := ⟨.committees, "村（居）民委员会", "加强档案管理，做好档案的收集、整理、保管和利用工作", false⟩
theorem rule_e1e500a7f7be_3 (xs : List Entry) :
    review check_e1e500a7f7be_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1e500a7f7be_3 x :=
  witness _ _
example : tests check_e1e500a7f7be_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十二条（节选）　任何单位和个人不得进行涂写、刻画等破坏文物古迹和人文景观的活动。
普遍禁止
-/
def check_0bc4ca759e9e_22 : Rule := ⟨.publicActors, "任何单位和个人", "进行涂写、刻画等破坏文物古迹和人文景观的活动", true⟩
theorem rule_0bc4ca759e9e_22 (xs : List Entry) :
    review check_0bc4ca759e9e_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0bc4ca759e9e_22 x :=
  witness _ _
example : tests check_0bc4ca759e9e_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十一条（节选）　县级以上地方人民政府及其有关部门应当建立健全落实市场准入负面清单制度的工作机制，及时排查、整治违背市场准入负面清单制度的行为，并按照规定归集和定期通报排查、整治的相关案例。
县级以上职责
-/
def check_7598e0f34fdd_11 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "建立健全落实市场准入负面清单制度的工作机制，及时排查、整治违背市场准入负面清单制度的行为，并按照规定归集和定期通报排查、整治的相关案例", false⟩
theorem rule_7598e0f34fdd_11 (xs : List Entry) :
    review check_7598e0f34fdd_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7598e0f34fdd_11 x :=
  witness _ _
example : tests check_7598e0f34fdd_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第二十条（节选）　县级以上地方人民政府应当为符合条件的民营经济组织依法开展股份制改造、到境内外证券交易所上市或者在全国中小企业股份转让系统、区域性股权市场挂牌交易提供辅导和服务，支持民营经济组织通过发行股票、债券、资产证券化等方式直接融资，拓展融资渠道。
县级以上职责
-/
def check_7598e0f34fdd_20 : Rule := ⟨.countyUp, "县级以上地方人民政府", "为符合条件的民营经济组织依法开展股份制改造、到境内外证券交易所上市或者在全国中小企业股份转让系统、区域性股权市场挂牌交易提供辅导和服务，支持民营经济组织通过发行股票、债券、资产证券化等方式直接融资，拓展融资渠道", false⟩
theorem rule_7598e0f34fdd_20 (xs : List Entry) :
    review check_7598e0f34fdd_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7598e0f34fdd_20 x :=
  witness _ _
example : tests check_7598e0f34fdd_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第五条（节选）　县级以上地方人民政府有关部门应当按照各自职责，共同做好气候资源保护和利用有关工作。
县级以上职责
-/
def check_2f2ccac6d2cf_5 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，共同做好气候资源保护和利用有关工作", false⟩
theorem rule_2f2ccac6d2cf_5 (xs : List Entry) :
    review check_2f2ccac6d2cf_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f2ccac6d2cf_5 x :=
  witness _ _
example : tests check_2f2ccac6d2cf_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第八条（节选）　县级以上地方人民政府以及有关部门、县级以上气象主管机构应当加强气候资源保护和利用法律法规以及相关知识的宣传普及，增强社会公众对气候资源保护和利用的意识。
县级以上职责
-/
def check_2f2ccac6d2cf_8 : Rule := ⟨.countyUp, "县级以上地方人民政府以及有关部门、县级以上气象主管机构", "加强气候资源保护和利用法律法规以及相关知识的宣传普及，增强社会公众对气候资源保护和利用的意识", false⟩
theorem rule_2f2ccac6d2cf_8 (xs : List Entry) :
    review check_2f2ccac6d2cf_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f2ccac6d2cf_8 x :=
  witness _ _
example : tests check_2f2ccac6d2cf_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第十九条（节选）　县级以上地方人民政府应当推广应用气候资源区划成果。
县级以上职责
-/
def check_2f2ccac6d2cf_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "推广应用气候资源区划成果", false⟩
theorem rule_2f2ccac6d2cf_19 (xs : List Entry) :
    review check_2f2ccac6d2cf_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f2ccac6d2cf_19 x :=
  witness _ _
example : tests check_2f2ccac6d2cf_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十三条（节选）　县级以上地方人民政府及其有关部门、气象主管机构应当加强气候资源保护的监督管理，依法查处破坏气候资源的违法行为。
县级以上职责
-/
def check_2f2ccac6d2cf_33 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门、气象主管机构", "加强气候资源保护的监督管理，依法查处破坏气候资源的违法行为", false⟩
theorem rule_2f2ccac6d2cf_33 (xs : List Entry) :
    review check_2f2ccac6d2cf_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f2ccac6d2cf_33 x :=
  witness _ _
example : tests check_2f2ccac6d2cf_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十条（节选）　县级以上地方人民政府自然资源、住房和城乡建设等有关部门应当按照国家规定的气象探测环境保护范围的标准，审批建设项目。
县级以上职责
-/
def check_3ff2f7382de5_10 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源、住房和城乡建设等有关部门", "按照国家规定的气象探测环境保护范围的标准，审批建设项目", false⟩
theorem rule_3ff2f7382de5_10 (xs : List Entry) :
    review check_3ff2f7382de5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ff2f7382de5_10 x :=
  witness _ _
example : tests check_3ff2f7382de5_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第五条（节选）　县级以上地方人民政府应当对本行政区域内水利工程安全负责。
县级以上职责
-/
def check_9d12f80c5e90_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对本行政区域内水利工程安全负责", false⟩
theorem rule_9d12f80c5e90_5 (xs : List Entry) :
    review check_9d12f80c5e90_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d12f80c5e90_5 x :=
  witness _ _
example : tests check_9d12f80c5e90_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第八条（节选）　县级以上地方人民政府相关部门应当依法确定水利工程产权并颁发产权证书。
县级以上职责
-/
def check_9d12f80c5e90_8 : Rule := ⟨.countyUp, "县级以上地方人民政府相关部门", "依法确定水利工程产权并颁发产权证书", false⟩
theorem rule_9d12f80c5e90_8 (xs : List Entry) :
    review check_9d12f80c5e90_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d12f80c5e90_8 x :=
  witness _ _
example : tests check_9d12f80c5e90_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十一条（节选）　县级以上地方人民政府应当根据主体功能区划、重点流域生态系统和资源环境承载能力，实施国土空间分区、分类用途管制，优化工业布局、产业结构与用地结构。
县级以上职责
-/
def check_b68f96ee18c7_11 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据主体功能区划、重点流域生态系统和资源环境承载能力，实施国土空间分区、分类用途管制，优化工业布局、产业结构与用地结构", false⟩
theorem rule_b68f96ee18c7_11 (xs : List Entry) :
    review check_b68f96ee18c7_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b68f96ee18c7_11 x :=
  witness _ _
example : tests check_b68f96ee18c7_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第四十七条（节选）　县级以上地方人民政府应当组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。
县级以上职责
-/
def check_b68f96ee18c7_47 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况", false⟩
theorem rule_b68f96ee18c7_47 (xs : List Entry) :
    review check_b68f96ee18c7_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b68f96ee18c7_47 x :=
  witness _ _
example : tests check_b68f96ee18c7_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第十七条（节选）　县级以上地方人民政府应当加强小流域治理，开展水污染情况监测，加强畜禽、水产养殖等污染防治，控制面源污染，保障水质安全。
县级以上职责
-/
def check_2cd644869775_17 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强小流域治理，开展水污染情况监测，加强畜禽、水产养殖等污染防治，控制面源污染，保障水质安全", false⟩
theorem rule_2cd644869775_17 (xs : List Entry) :
    review check_2cd644869775_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cd644869775_17 x :=
  witness _ _
example : tests check_2cd644869775_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第二十三条（节选）　县级以上地方人民政府水行政主管部门应当根据省人民政府批准下达的地下水取水总量控制指标和地下水水位控制指标，确定本行政区域内年度地下水取水计划，并报上一级人民政府水行政主管部门备案。
县级以上职责
-/
def check_2cd644869775_23 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政主管部门", "根据省人民政府批准下达的地下水取水总量控制指标和地下水水位控制指标，确定本行政区域内年度地下水取水计划，并报上一级人民政府水行政主管部门备案", false⟩
theorem rule_2cd644869775_23 (xs : List Entry) :
    review check_2cd644869775_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cd644869775_23 x :=
  witness _ _
example : tests check_2cd644869775_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十条（节选）　县级以上地方人民政府应当组织对本行政区域内已建的水电站开展综合论证，实施分类整治。
县级以上职责
-/
def check_2cd644869775_30 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织对本行政区域内已建的水电站开展综合论证，实施分类整治", false⟩
theorem rule_2cd644869775_30 (xs : List Entry) :
    review check_2cd644869775_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cd644869775_30 x :=
  witness _ _
example : tests check_2cd644869775_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十三条（节选）　县级以上地方人民政府水行政主管部门应当会同有关部门，遵循水资源供需协调、综合平衡、保护生态、厉行节约、合理开源的原则，制订水中长期供求规划。
县级以上职责
-/
def check_2cd644869775_33 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政主管部门", "会同有关部门，遵循水资源供需协调、综合平衡、保护生态、厉行节约、合理开源的原则，制订水中长期供求规划", false⟩
theorem rule_2cd644869775_33 (xs : List Entry) :
    review check_2cd644869775_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cd644869775_33 x :=
  witness _ _
example : tests check_2cd644869775_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十四条（节选）　县级以上地方人民政府水行政主管部门应当根据水量分配方案对水资源实行统一调度，优先满足城乡居民生活用水，保障基本生态用水和粮食生产合理用水。
县级以上职责
-/
def check_2cd644869775_34 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政主管部门", "根据水量分配方案对水资源实行统一调度，优先满足城乡居民生活用水，保障基本生态用水和粮食生产合理用水", false⟩
theorem rule_2cd644869775_34 (xs : List Entry) :
    review check_2cd644869775_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cd644869775_34 x :=
  witness _ _
example : tests check_2cd644869775_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门应当在各自职责范围内做好河道保护管理的相关工作。
县级以上职责
-/
def check_798fa7fb70fa_5 : Rule := ⟨.countyUp, "县级以上地方人民政府其他有关部门", "在各自职责范围内做好河道保护管理的相关工作", false⟩
theorem rule_798fa7fb70fa_5 (xs : List Entry) :
    review check_798fa7fb70fa_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798fa7fb70fa_5 x :=
  witness _ _
example : tests check_798fa7fb70fa_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第十九条（节选）　县级以上地方人民政府应当组织水利、国土资源、城乡规划、交通运输、林业等行政主管部门，根据河流生态空间管制的需要以及省人民政府规定的界限标准，在河道岸线外侧划定河岸生态地保护范围，并予以公布。
县级以上职责
-/
def check_798fa7fb70fa_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织水利、国土资源、城乡规划、交通运输、林业等行政主管部门，根据河流生态空间管制的需要以及省人民政府规定的界限标准，在河道岸线外侧划定河岸生态地保护范围，并予以公布", false⟩
theorem rule_798fa7fb70fa_19 (xs : List Entry) :
    review check_798fa7fb70fa_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798fa7fb70fa_19 x :=
  witness _ _
example : tests check_798fa7fb70fa_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第二十七条（节选）　县级以上地方人民政府水行政主管部门应当会同交通运输行政主管部门制定堤顶、堤上水闸及其护堤地公路的管理和维护办法，明确安全防护措施，以及养护责任主体和经费。
县级以上职责
-/
def check_798fa7fb70fa_27 : Rule := ⟨.countyUp, "县级以上地方人民政府水行政主管部门", "会同交通运输行政主管部门制定堤顶、堤上水闸及其护堤地公路的管理和维护办法，明确安全防护措施，以及养护责任主体和经费", false⟩
theorem rule_798fa7fb70fa_27 (xs : List Entry) :
    review check_798fa7fb70fa_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_798fa7fb70fa_27 x :=
  witness _ _
example : tests check_798fa7fb70fa_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十一条（节选）　县级以上地方人民政府工业和信息化、市场监督管理、公安、交通运输、商务等部门应当按照职责分工，依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查。
县级以上职责
-/
def check_a068e8f87dec_11 : Rule := ⟨.countyUp, "县级以上地方人民政府工业和信息化、市场监督管理、公安、交通运输、商务等部门", "按照职责分工，依法加强对货物运输车辆生产、销售、改装、维修、回收拆解企业的监督检查", false⟩
theorem rule_a068e8f87dec_11 (xs : List Entry) :
    review check_a068e8f87dec_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a068e8f87dec_11 x :=
  witness _ _
example : tests check_a068e8f87dec_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区法治宣传教育工作。
乡镇和街道职责
-/
def check_a256317e1ab8_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区法治宣传教育工作", false⟩
theorem rule_a256317e1ab8_5 (xs : List Entry) :
    review check_a256317e1ab8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a256317e1ab8_5 x :=
  witness _ _
example : tests check_a256317e1ab8_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十四条（节选）　村（居）民委员会应当配合有关部门，引导村（居）民依法维护权益、表达诉求、解决纠纷、参与自治管理，并加强对流动人口的法治宣传教育。
村居委员会职责
-/
def check_a256317e1ab8_14 : Rule := ⟨.committees, "村（居）民委员会", "配合有关部门，引导村（居）民依法维护权益、表达诉求、解决纠纷、参与自治管理，并加强对流动人口的法治宣传教育", false⟩
theorem rule_a256317e1ab8_14 (xs : List Entry) :
    review check_a256317e1ab8_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a256317e1ab8_14 x :=
  witness _ _
example : tests check_a256317e1ab8_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十六条（节选）　县级以上地方人民政府文化、新闻出版广电等部门应当组织开展法治文艺创作、展播和演出等法治宣传教育活动。
县级以上职责
-/
def check_a256317e1ab8_16 : Rule := ⟨.countyUp, "县级以上地方人民政府文化、新闻出版广电等部门", "组织开展法治文艺创作、展播和演出等法治宣传教育活动", false⟩
theorem rule_a256317e1ab8_16 (xs : List Entry) :
    review check_a256317e1ab8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a256317e1ab8_16 x :=
  witness _ _
example : tests check_a256317e1ab8_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十二条（节选）　任何单位和个人不得妨碍海上搜寻救助行动的协调和指挥。
普遍禁止
-/
def check_f310a655a25c_22 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍海上搜寻救助行动的协调和指挥", true⟩
theorem rule_f310a655a25c_22 (xs : List Entry) :
    review check_f310a655a25c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f310a655a25c_22 x :=
  witness _ _
example : tests check_f310a655a25c_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三十条（节选）　任何单位和个人不得编造、传播有关海上搜寻救助工作的虚假信息。
普遍禁止
-/
def check_f310a655a25c_30 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关海上搜寻救助工作的虚假信息", true⟩
theorem rule_f310a655a25c_30 (xs : List Entry) :
    review check_f310a655a25c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f310a655a25c_30 x :=
  witness _ _
example : tests check_f310a655a25c_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十五条（节选）　任何单位和个人不得擅自建造、改造、拆解、交易乡镇船舶。
普遍禁止
-/
def check_2a297d8fe7c6_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自建造、改造、拆解、交易乡镇船舶", true⟩
theorem rule_2a297d8fe7c6_25 (xs : List Entry) :
    review check_2a297d8fe7c6_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a297d8fe7c6_25 x :=
  witness _ _
example : tests check_2a297d8fe7c6_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第四条（节选）　地方各级人民政府及有关部门应当加强海洋法律、法规的宣传教育，鼓励海洋环境科学技术的研究开发和先进适用技术的推广应用，广泛开展海洋环境保护的对外合作与交流，促进海洋环境保护产业的发展。
各级职责
-/
def check_827a225daf50_4 : Rule := ⟨.localLevels, "地方各级人民政府及有关部门", "加强海洋法律、法规的宣传教育，鼓励海洋环境科学技术的研究开发和先进适用技术的推广应用，广泛开展海洋环境保护的对外合作与交流，促进海洋环境保护产业的发展", false⟩
theorem rule_827a225daf50_4 (xs : List Entry) :
    review check_827a225daf50_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_827a225daf50_4 x :=
  witness _ _
example : tests check_827a225daf50_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第三十二条（节选）　县级以上地方人民政府文化和旅游、教育、广播电视、工业和信息化等有关部门应当加强海洋文化保护和科普宣传。
县级以上职责
-/
def check_94ce44fbded7_32 : Rule := ⟨.countyUp, "县级以上地方人民政府文化和旅游、教育、广播电视、工业和信息化等有关部门", "加强海洋文化保护和科普宣传", false⟩
theorem rule_94ce44fbded7_32 (xs : List Entry) :
    review check_94ce44fbded7_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ce44fbded7_32 x :=
  witness _ _
example : tests check_94ce44fbded7_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十六条（节选）　任何单位、个人不得违法划定停车泊位和设置其他设施、障碍物，占用、阻塞公共疏散通道、安全出口、消防车通道、消防车登高操作场地。
普遍禁止
-/
def check_ef8e53219b83_36 : Rule := ⟨.publicActors, "任何单位、个人", "违法划定停车泊位和设置其他设施、障碍物，占用、阻塞公共疏散通道、安全出口、消防车通道、消防车登高操作场地", true⟩
theorem rule_ef8e53219b83_36 (xs : List Entry) :
    review check_ef8e53219b83_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef8e53219b83_36 x :=
  witness _ _
example : tests check_ef8e53219b83_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第十二条（节选）　县级以上地方人民政府必须组织建设渔港公用的航道和航标、导航、通信预警等安全设施。
县级以上职责
-/
def check_e15f6fdb746a_12 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织建设渔港公用的航道和航标、导航、通信预警等安全设施", false⟩
theorem rule_e15f6fdb746a_12 (xs : List Entry) :
    review check_e15f6fdb746a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e15f6fdb746a_12 x :=
  witness _ _
example : tests check_e15f6fdb746a_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第四条（节选）　县级以上地方人民政府应当加强对湿地保护工作的领导，将其纳入本行政区域国民经济和社会发展规划，建立湿地保护工作目标责任制，加大湿地保护投入，所需经费按照事权划分原则列入预算。
县级以上职责
-/
def check_34bc449f8e32_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对湿地保护工作的领导，将其纳入本行政区域国民经济和社会发展规划，建立湿地保护工作目标责任制，加大湿地保护投入，所需经费按照事权划分原则列入预算", false⟩
theorem rule_34bc449f8e32_4 (xs : List Entry) :
    review check_34bc449f8e32_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34bc449f8e32_4 x :=
  witness _ _
example : tests check_34bc449f8e32_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当做好湿地保护的相关工作，村（居）民委员会予以协助。
乡镇和街道职责
-/
def check_34bc449f8e32_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好湿地保护的相关工作，村（居）民委员会予以协助", false⟩
theorem rule_34bc449f8e32_6 (xs : List Entry) :
    review check_34bc449f8e32_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34bc449f8e32_6 x :=
  witness _ _
example : tests check_34bc449f8e32_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十二条（节选）　县级以上地方人民政府应当根据本行政区域燃气发展规划，加大对城乡燃气设施建设的投入力度，推进工业聚集区、产业园区和符合燃气发展条件的农村地区建设燃气管网并使用管道燃气。
县级以上职责
-/
def check_1289ae3a3fe4_12 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据本行政区域燃气发展规划，加大对城乡燃气设施建设的投入力度，推进工业聚集区、产业园区和符合燃气发展条件的农村地区建设燃气管网并使用管道燃气", false⟩
theorem rule_1289ae3a3fe4_12 (xs : List Entry) :
    review check_1289ae3a3fe4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1289ae3a3fe4_12 x :=
  witness _ _
example : tests check_1289ae3a3fe4_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十六条（节选）　县级以上地方人民政府应当将城镇管道燃气设施老化更新改造作为城市更新的重要内容，与城镇老旧小区改造充分衔接，加大财政支持力度，有效推动城镇老旧小区管道燃气设施更新改造。
县级以上职责
-/
def check_1289ae3a3fe4_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将城镇管道燃气设施老化更新改造作为城市更新的重要内容，与城镇老旧小区改造充分衔接，加大财政支持力度，有效推动城镇老旧小区管道燃气设施更新改造", false⟩
theorem rule_1289ae3a3fe4_16 (xs : List Entry) :
    review check_1289ae3a3fe4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1289ae3a3fe4_16 x :=
  witness _ _
example : tests check_1289ae3a3fe4_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五条（节选）　村（居）民委员会应当协助、配合乡（镇）人民政府或者街道办事处做好物业管理相关工作。
村居委员会职责
-/
def check_52156570acf2_5 : Rule := ⟨.committees, "村（居）民委员会", "协助、配合乡（镇）人民政府或者街道办事处做好物业管理相关工作", false⟩
theorem rule_52156570acf2_5 (xs : List Entry) :
    review check_52156570acf2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52156570acf2_5 x :=
  witness _ _
example : tests check_52156570acf2_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十条（节选）　任何单位和个人不得冒用或者使用伪造的牲畜屠宰证书和牲畜屠宰标志牌。
普遍禁止
-/
def check_f61940fa982d_30 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的牲畜屠宰证书和牲畜屠宰标志牌", true⟩
theorem rule_f61940fa982d_30 (xs : List Entry) :
    review check_f61940fa982d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f61940fa982d_30 x :=
  witness _ _
example : tests check_f61940fa982d_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十七条（节选）　县级以上地方人民政府农业农村主管部门应当根据风险监测结果，确定监督管理重点、方式和频次，加强对牲畜定点屠宰场点质量安全管理状况的监督检查。
县级以上职责
-/
def check_f61940fa982d_37 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村主管部门", "根据风险监测结果，确定监督管理重点、方式和频次，加强对牲畜定点屠宰场点质量安全管理状况的监督检查", false⟩
theorem rule_f61940fa982d_37 (xs : List Entry) :
    review check_f61940fa982d_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f61940fa982d_37 x :=
  witness _ _
example : tests check_f61940fa982d_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第四十条（节选）　县级以上地方人民政府农业农村、市场监督管理等有关部门应当按照职责分工加强对牲畜产品质量安全监督管理的协调配合和执法衔接，依托省一体化大融合行政执法平台等及时通报和共享牲畜产品质量安全监督管理信息，确保从屠宰到消费各环节的牲畜产品质量安全。
县级以上职责
-/
def check_f61940fa982d_40 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、市场监督管理等有关部门", "按照职责分工加强对牲畜产品质量安全监督管理的协调配合和执法衔接，依托省一体化大融合行政执法平台等及时通报和共享牲畜产品质量安全监督管理信息，确保从屠宰到消费各环节的牲畜产品质量安全", false⟩
theorem rule_f61940fa982d_40 (xs : List Entry) :
    review check_f61940fa982d_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f61940fa982d_40 x :=
  witness _ _
example : tests check_f61940fa982d_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好生态公益林保护和管理工作。
乡镇和街道职责
-/
def check_f4396bc09c9d_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好生态公益林保护和管理工作", false⟩
theorem rule_f4396bc09c9d_5 (xs : List Entry) :
    review check_f4396bc09c9d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4396bc09c9d_5 x :=
  witness _ _
example : tests check_f4396bc09c9d_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第三十三条（节选）　县级以上地方人民政府林业主管部门应当加强对森林生态效益补偿资金的管理，会同财政部门定期开展专项检查。
县级以上职责
-/
def check_f4396bc09c9d_33 : Rule := ⟨.countyUp, "县级以上地方人民政府林业主管部门", "加强对森林生态效益补偿资金的管理，会同财政部门定期开展专项检查", false⟩
theorem rule_f4396bc09c9d_33 (xs : List Entry) :
    review check_f4396bc09c9d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4396bc09c9d_33 x :=
  witness _ _
example : tests check_f4396bc09c9d_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当根据生态文明建设的有关要求，做好本行政区域生态文明建设工作。
乡镇和街道职责
-/
def check_a6d04900bfbf_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据生态文明建设的有关要求，做好本行政区域生态文明建设工作", false⟩
theorem rule_a6d04900bfbf_4 (xs : List Entry) :
    review check_a6d04900bfbf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_4 x :=
  witness _ _
example : tests check_a6d04900bfbf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第九条（节选）　县级以上地方人民政府应当将生态保护红线作为规划编制及有关决策的重要依据。
县级以上职责
-/
def check_a6d04900bfbf_9 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将生态保护红线作为规划编制及有关决策的重要依据", false⟩
theorem rule_a6d04900bfbf_9 (xs : List Entry) :
    review check_a6d04900bfbf_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_9 x :=
  witness _ _
example : tests check_a6d04900bfbf_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第二十二条（节选）　县级以上地方人民政府国土资源主管部门、生态环境主管部门和安全生产监督管理部门应当指导、监督采矿权人加强矿产资源开发利用过程中的土壤污染防治和矿山地质环境监测，做好矿山恢复治理和尾矿库安全管理工作。
县级以上职责
-/
def check_a6d04900bfbf_22 : Rule := ⟨.countyUp, "县级以上地方人民政府国土资源主管部门、生态环境主管部门和安全生产监督管理部门", "指导、监督采矿权人加强矿产资源开发利用过程中的土壤污染防治和矿山地质环境监测，做好矿山恢复治理和尾矿库安全管理工作", false⟩
theorem rule_a6d04900bfbf_22 (xs : List Entry) :
    review check_a6d04900bfbf_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_22 x :=
  witness _ _
example : tests check_a6d04900bfbf_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第三十二条（节选）　县级以上地方人民政府应当对排放污染物超过规定标准或者总量控制要求、存在严重环境污染隐患且拒不自行治理的违法排污企业，探索建立第三方治理机制，加强对第三方治理机构的监管，建立违法行为信息公开、责任追究和退出机制。
县级以上职责
-/
def check_a6d04900bfbf_32 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对排放污染物超过规定标准或者总量控制要求、存在严重环境污染隐患且拒不自行治理的违法排污企业，探索建立第三方治理机制，加强对第三方治理机构的监管，建立违法行为信息公开、责任追究和退出机制", false⟩
theorem rule_a6d04900bfbf_32 (xs : List Entry) :
    review check_a6d04900bfbf_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_32 x :=
  witness _ _
example : tests check_a6d04900bfbf_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第三十五条（节选）　县级以上地方人民政府经信、发展和改革主管部门应当落实国家产业结构调整优化政策，限期淘汰落后生产技术、工艺、装备。
县级以上职责
-/
def check_a6d04900bfbf_35 : Rule := ⟨.countyUp, "县级以上地方人民政府经信、发展和改革主管部门", "落实国家产业结构调整优化政策，限期淘汰落后生产技术、工艺、装备", false⟩
theorem rule_a6d04900bfbf_35 (xs : List Entry) :
    review check_a6d04900bfbf_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_35 x :=
  witness _ _
example : tests check_a6d04900bfbf_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第四十一条（节选）　县级以上地方人民政府住房和城乡建设、交通运输等有关主管部门应当加强对施工活动的监督管理，加快推进绿色施工。
县级以上职责
-/
def check_a6d04900bfbf_41 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设、交通运输等有关主管部门", "加强对施工活动的监督管理，加快推进绿色施工", false⟩
theorem rule_a6d04900bfbf_41 (xs : List Entry) :
    review check_a6d04900bfbf_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_41 x :=
  witness _ _
example : tests check_a6d04900bfbf_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五十七条（节选）　县级以上地方人民政府应当建立生态环境污染公共监测预警机制，定期对大气环境、水环境、海洋环境、土壤环境、森林资源系统、湿地生态系统、固体废物、声环境等进行监测，并向社会公布监测结果。
县级以上职责
-/
def check_a6d04900bfbf_57 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立生态环境污染公共监测预警机制，定期对大气环境、水环境、海洋环境、土壤环境、森林资源系统、湿地生态系统、固体废物、声环境等进行监测，并向社会公布监测结果", false⟩
theorem rule_a6d04900bfbf_57 (xs : List Entry) :
    review check_a6d04900bfbf_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_57 x :=
  witness _ _
example : tests check_a6d04900bfbf_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第五十九条（节选）　县级以上地方人民政府应当建立充分反映资源消耗、环境损害和生态效益的生态文明建设目标评价考核制度，并将资源利用、环境治理、环境质量、生态保护、增长质量、绿色生活、公众满意程度等经济社会发展的生态文明建设指标以及生态文明建设重大目标任务完成情况纳入目标考核体系。
县级以上职责
-/
def check_a6d04900bfbf_59 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立充分反映资源消耗、环境损害和生态效益的生态文明建设目标评价考核制度，并将资源利用、环境治理、环境质量、生态保护、增长质量、绿色生活、公众满意程度等经济社会发展的生态文明建设指标以及生态文明建设重大目标任务完成情况纳入目标考核体系", false⟩
theorem rule_a6d04900bfbf_59 (xs : List Entry) :
    review check_a6d04900bfbf_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6d04900bfbf_59 x :=
  witness _ _
example : tests check_a6d04900bfbf_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当明确承担生态环境保护责任的人员，按照职责依法做好生态环境保护工作。
乡镇和街道职责
-/
def check_476cf185ee3b_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确承担生态环境保护责任的人员，按照职责依法做好生态环境保护工作", false⟩
theorem rule_476cf185ee3b_5 (xs : List Entry) :
    review check_476cf185ee3b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_476cf185ee3b_5 x :=
  witness _ _
example : tests check_476cf185ee3b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十一条（节选）　县级以上地方人民政府应当建立生态环境协同保护机制和污染防治工作协调机制，协商跨区域污染防治重大事项，强化环境资源信息共享以及污染预警应急联动，加强跨区域、跨流域环境污染联防联控，共同做好区域生态环境保护和污染治理工作。
县级以上职责
-/
def check_476cf185ee3b_11 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立生态环境协同保护机制和污染防治工作协调机制，协商跨区域污染防治重大事项，强化环境资源信息共享以及污染预警应急联动，加强跨区域、跨流域环境污染联防联控，共同做好区域生态环境保护和污染治理工作", false⟩
theorem rule_476cf185ee3b_11 (xs : List Entry) :
    review check_476cf185ee3b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_476cf185ee3b_11 x :=
  witness _ _
example : tests check_476cf185ee3b_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第四十三条（节选）　任何单位和个人不得教唆、胁迫、指使、协助他人窃电或者向他人传授窃电方法。
普遍禁止
-/
def check_e3195043a382_43 : Rule := ⟨.publicActors, "任何单位和个人", "教唆、胁迫、指使、协助他人窃电或者向他人传授窃电方法", true⟩
theorem rule_e3195043a382_43 (xs : List Entry) :
    review check_e3195043a382_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3195043a382_43 x :=
  witness _ _
example : tests check_e3195043a382_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第八条（节选）　县级以上地方人民政府发展和改革、教育、科技、工业和信息化、卫生健康等部门应当强化重点产业发展和科技创新中的知识产权导向，鼓励将知识产权产出和运用作为利用财政资金的高技术产业发展项目、科技计划项目等立项和验收的内容和依据。
县级以上职责
-/
def check_1a181ee11d8c_8 : Rule := ⟨.countyUp, "县级以上地方人民政府发展和改革、教育、科技、工业和信息化、卫生健康等部门", "强化重点产业发展和科技创新中的知识产权导向，鼓励将知识产权产出和运用作为利用财政资金的高技术产业发展项目、科技计划项目等立项和验收的内容和依据", false⟩
theorem rule_1a181ee11d8c_8 (xs : List Entry) :
    review check_1a181ee11d8c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a181ee11d8c_8 x :=
  witness _ _
example : tests check_1a181ee11d8c_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十三条（节选）　县级以上地方人民政府及其有关部门应当建立健全法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、交通运输、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度，推动自然人在社会交往、经济活动、公共服务等方面诚信自律。
县级以上职责
-/
def check_57dff31da651_13 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "建立健全法律、金融、会计、审计、医疗、教育、家政、工程建设、生态环境、交通运输、平台经济等领域从业人员和取得国家职业资格人员等重点职业人群的信用管理制度，推动自然人在社会交往、经济活动、公共服务等方面诚信自律", false⟩
theorem rule_57dff31da651_13 (xs : List Entry) :
    review check_57dff31da651_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57dff31da651_13 x :=
  witness _ _
example : tests check_57dff31da651_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十四条（节选）　地方各级人民政府及其有关部门应当推动在市场准入、行政审批、政府采购、招商引资、资质审核、申请优惠政策等公共管理领域充分使用公共信用报告。
各级职责
-/
def check_57dff31da651_34 : Rule := ⟨.localLevels, "地方各级人民政府及其有关部门", "推动在市场准入、行政审批、政府采购、招商引资、资质审核、申请优惠政策等公共管理领域充分使用公共信用报告", false⟩
theorem rule_57dff31da651_34 (xs : List Entry) :
    review check_57dff31da651_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57dff31da651_34 x :=
  witness _ _
example : tests check_57dff31da651_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第三条（节选）　任何单位和个人不得以社会科学普及的名义从事危害国家安全、损害社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_aa9f8bfcad5f_3 : Rule := ⟨.publicActors, "任何单位和个人", "以社会科学普及的名义从事危害国家安全、损害社会公共利益或者他人合法权益的活动", true⟩
theorem rule_aa9f8bfcad5f_3 (xs : List Entry) :
    review check_aa9f8bfcad5f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa9f8bfcad5f_3 x :=
  witness _ _
example : tests check_aa9f8bfcad5f_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当利用文化馆（站）、集市等公共场所开展经常性的社会科学普及活动。
乡镇和街道职责
-/
def check_aa9f8bfcad5f_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "利用文化馆（站）、集市等公共场所开展经常性的社会科学普及活动", false⟩
theorem rule_aa9f8bfcad5f_9 (xs : List Entry) :
    review check_aa9f8bfcad5f_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa9f8bfcad5f_9 x :=
  witness _ _
example : tests check_aa9f8bfcad5f_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十三条（节选）　地方各级人民政府应当采取措施，扶持和促进社会科学普及产业发展。
各级职责
-/
def check_aa9f8bfcad5f_23 : Rule := ⟨.localLevels, "地方各级人民政府", "采取措施，扶持和促进社会科学普及产业发展", false⟩
theorem rule_aa9f8bfcad5f_23 (xs : List Entry) :
    review check_aa9f8bfcad5f_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa9f8bfcad5f_23 x :=
  witness _ _
example : tests check_aa9f8bfcad5f_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十九条（节选）　县级以上地方人民政府卫生行政部门应当会同公安机关、司法行政部门，根据戒毒医疗服务资源和戒毒治疗需求，制定本行政区域戒毒医疗机构建设规划，并纳入当地卫生医疗机构建设规划。
县级以上职责
-/
def check_573f0acfc483_29 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生行政部门", "会同公安机关、司法行政部门，根据戒毒医疗服务资源和戒毒治疗需求，制定本行政区域戒毒医疗机构建设规划，并纳入当地卫生医疗机构建设规划", false⟩
theorem rule_573f0acfc483_29 (xs : List Entry) :
    review check_573f0acfc483_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_573f0acfc483_29 x :=
  witness _ _
example : tests check_573f0acfc483_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十条（节选）　县级以上地方人民政府应当安排专项经费保障社区戒毒、社区康复工作开展。
县级以上职责
-/
def check_573f0acfc483_30 : Rule := ⟨.countyUp, "县级以上地方人民政府", "安排专项经费保障社区戒毒、社区康复工作开展", false⟩
theorem rule_573f0acfc483_30 (xs : List Entry) :
    review check_573f0acfc483_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_573f0acfc483_30 x :=
  witness _ _
example : tests check_573f0acfc483_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十二条（节选）　任何单位或者个人不得接受无种子生产经营许可证的单位或者个人委托，为其生产或者代销种子。
普遍禁止
-/
def check_8bdf4ba8a836_22 : Rule := ⟨.publicActors, "任何单位或者个人", "接受无种子生产经营许可证的单位或者个人委托，为其生产或者代销种子", true⟩
theorem rule_8bdf4ba8a836_22 (xs : List Entry) :
    review check_8bdf4ba8a836_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bdf4ba8a836_22 x :=
  witness _ _
example : tests check_8bdf4ba8a836_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第二十九条（节选）　县级以上地方人民政府农业农村、林业主管部门应当加强对种子质量的监督检查。
县级以上职责
-/
def check_8bdf4ba8a836_29 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、林业主管部门", "加强对种子质量的监督检查", false⟩
theorem rule_8bdf4ba8a836_29 (xs : List Entry) :
    review check_8bdf4ba8a836_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bdf4ba8a836_29 x :=
  witness _ _
example : tests check_8bdf4ba8a836_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十二条（节选）　县级以上地方人民政府农业农村、林业主管部门应当建立举报和投诉制度，受理对违法生产经营种子行为和有关种子质量问题的举报和投诉，并依法予以处理。
县级以上职责
-/
def check_8bdf4ba8a836_32 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、林业主管部门", "建立举报和投诉制度，受理对违法生产经营种子行为和有关种子质量问题的举报和投诉，并依法予以处理", false⟩
theorem rule_8bdf4ba8a836_32 (xs : List Entry) :
    review check_8bdf4ba8a836_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bdf4ba8a836_32 x :=
  witness _ _
example : tests check_8bdf4ba8a836_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第三十四条（节选）　县级以上地方人民政府农业农村、林业主管部门应当制定良种推广计划，定期公布适宜当地推广种植的品种目录。
县级以上职责
-/
def check_8bdf4ba8a836_34 : Rule := ⟨.countyUp, "县级以上地方人民政府农业农村、林业主管部门", "制定良种推广计划，定期公布适宜当地推广种植的品种目录", false⟩
theorem rule_8bdf4ba8a836_34 (xs : List Entry) :
    review check_8bdf4ba8a836_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8bdf4ba8a836_34 x :=
  witness _ _
example : tests check_8bdf4ba8a836_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第五条（节选）　任何组织和个人不得以科普为名从事损害国家利益、社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_d253e906b541_5 : Rule := ⟨.publicActors, "任何组织和个人", "以科普为名从事损害国家利益、社会公共利益或者他人合法权益的活动", true⟩
theorem rule_d253e906b541_5 (xs : List Entry) :
    review check_d253e906b541_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d253e906b541_5 x :=
  witness _ _
example : tests check_d253e906b541_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第十一条（节选）　县级以上地方人民政府科学技术、教育、新闻出版和文化等有关部门应当制定科普作品出版计划，组织有关专家进行科普创作，编写科普读物，每年出版一定数量的科普图书、电子和音像制品。
县级以上职责
-/
def check_d253e906b541_11 : Rule := ⟨.countyUp, "县级以上地方人民政府科学技术、教育、新闻出版和文化等有关部门", "制定科普作品出版计划，组织有关专家进行科普创作，编写科普读物，每年出版一定数量的科普图书、电子和音像制品", false⟩
theorem rule_d253e906b541_11 (xs : List Entry) :
    review check_d253e906b541_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d253e906b541_11 x :=
  witness _ _
example : tests check_d253e906b541_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第六条（节选）　县级以上地方人民政府应当根据本行政区域国民经济和社会发展规划，建立区域技术创新公共服务平台，支撑区域科学技术创新体系。
县级以上职责
-/
def check_4463078aba46_6 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据本行政区域国民经济和社会发展规划，建立区域技术创新公共服务平台，支撑区域科学技术创新体系", false⟩
theorem rule_4463078aba46_6 (xs : List Entry) :
    review check_4463078aba46_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4463078aba46_6 x :=
  witness _ _
example : tests check_4463078aba46_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第八条（节选）　地方各级人民政府及有关部门、机构应当加强科学技术普及工作，开展多种形式的科学技术普及活动，逐步建立和完善各级科学技术普及网络，提高全民科学文化素质。
各级职责
-/
def check_4463078aba46_8 : Rule := ⟨.localLevels, "地方各级人民政府及有关部门、机构", "加强科学技术普及工作，开展多种形式的科学技术普及活动，逐步建立和完善各级科学技术普及网络，提高全民科学文化素质", false⟩
theorem rule_4463078aba46_8 (xs : List Entry) :
    review check_4463078aba46_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4463078aba46_8 x :=
  witness _ _
example : tests check_4463078aba46_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十一条（节选）　县级以上地方人民政府应当加大对高新技术企业和创新型企业的扶持力度。
县级以上职责
-/
def check_4463078aba46_11 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加大对高新技术企业和创新型企业的扶持力度", false⟩
theorem rule_4463078aba46_11 (xs : List Entry) :
    review check_4463078aba46_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4463078aba46_11 x :=
  witness _ _
example : tests check_4463078aba46_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第二十四条（节选）　县级以上地方人民政府及其有关部门应当在科技企业孵化器的用地、平台建设、资金等方面提供优惠政策支持。
县级以上职责
-/
def check_4463078aba46_24 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "在科技企业孵化器的用地、平台建设、资金等方面提供优惠政策支持", false⟩
theorem rule_4463078aba46_24 (xs : List Entry) :
    review check_4463078aba46_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4463078aba46_24 x :=
  witness _ _
example : tests check_4463078aba46_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第五十三条（节选）　县级以上地方人民政府财政、审计、监察等行政部门应当依法对财政性科学技术资金的管理和使用情况进行监督检查。
县级以上职责
-/
def check_4463078aba46_53 : Rule := ⟨.countyUp, "县级以上地方人民政府财政、审计、监察等行政部门", "依法对财政性科学技术资金的管理和使用情况进行监督检查", false⟩
theorem rule_4463078aba46_53 (xs : List Entry) :
    review check_4463078aba46_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4463078aba46_53 x :=
  witness _ _
example : tests check_4463078aba46_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第六条（节选）　村（居）民委员会应当协助做好粮食安全保障相关工作。
村居委员会职责
-/
def check_3eec6a90b5bc_6 : Rule := ⟨.committees, "村（居）民委员会", "协助做好粮食安全保障相关工作", false⟩
theorem rule_3eec6a90b5bc_6 (xs : List Entry) :
    review check_3eec6a90b5bc_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3eec6a90b5bc_6 x :=
  witness _ _
example : tests check_3eec6a90b5bc_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第十八条（节选）　县级以上地方人民政府及其水利、农业农村、生态环境等有关部门应当加强水资源保护与管理，加强农田水利设施建设和维修养护，推进农业节水重大工程建设，发展节水型农业，提高粮食生产用水保障能力。
县级以上职责
-/
def check_3eec6a90b5bc_18 : Rule := ⟨.countyUp, "县级以上地方人民政府及其水利、农业农村、生态环境等有关部门", "加强水资源保护与管理，加强农田水利设施建设和维修养护，推进农业节水重大工程建设，发展节水型农业，提高粮食生产用水保障能力", false⟩
theorem rule_3eec6a90b5bc_18 (xs : List Entry) :
    review check_3eec6a90b5bc_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3eec6a90b5bc_18 x :=
  witness _ _
example : tests check_3eec6a90b5bc_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第二十二条（节选）　县级以上地方人民政府应当将政府粮食储备情况列为年度国有资产报告内容，向本级人民代表大会常务委员会报告。
县级以上职责
-/
def check_3eec6a90b5bc_22 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将政府粮食储备情况列为年度国有资产报告内容，向本级人民代表大会常务委员会报告", false⟩
theorem rule_3eec6a90b5bc_22 (xs : List Entry) :
    review check_3eec6a90b5bc_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3eec6a90b5bc_22 x :=
  witness _ _
example : tests check_3eec6a90b5bc_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五十四条（节选）　县级以上地方人民政府应当定期对本行政区域耕地保护和粮食安全责任落实情况开展监督检查，将耕地保护和粮食安全责任落实情况纳入对本级人民政府有关部门负责人、下级人民政府及其负责人的考核评价内容，建立健全激励和问责机制。
县级以上职责
-/
def check_3eec6a90b5bc_54 : Rule := ⟨.countyUp, "县级以上地方人民政府", "定期对本行政区域耕地保护和粮食安全责任落实情况开展监督检查，将耕地保护和粮食安全责任落实情况纳入对本级人民政府有关部门负责人、下级人民政府及其负责人的考核评价内容，建立健全激励和问责机制", false⟩
theorem rule_3eec6a90b5bc_54 (xs : List Entry) :
    review check_3eec6a90b5bc_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3eec6a90b5bc_54 x :=
  witness _ _
example : tests check_3eec6a90b5bc_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第六条（节选）　县级以上地方人民政府应当将红十字应急救援工作纳入整体应急体系建设，根据实际需要将备灾救灾物资储备库建设列入当地防灾减灾规划。
县级以上职责
-/
def check_73a95ddf73e6_6 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将红十字应急救援工作纳入整体应急体系建设，根据实际需要将备灾救灾物资储备库建设列入当地防灾减灾规划", false⟩
theorem rule_73a95ddf73e6_6 (xs : List Entry) :
    review check_73a95ddf73e6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a95ddf73e6_6 x :=
  witness _ _
example : tests check_73a95ddf73e6_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十条（节选）　地方各级人民政府应当为红十字志愿服务组织参与志愿服务活动提供必要条件，维护志愿者的合法权益。
各级职责
-/
def check_73a95ddf73e6_10 : Rule := ⟨.localLevels, "地方各级人民政府", "为红十字志愿服务组织参与志愿服务活动提供必要条件，维护志愿者的合法权益", false⟩
theorem rule_73a95ddf73e6_10 (xs : List Entry) :
    review check_73a95ddf73e6_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a95ddf73e6_10 x :=
  witness _ _
example : tests check_73a95ddf73e6_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十四条（节选）　县级以上地方人民政府有关部门应当按照国家规定畅通人体器官（组织）、造血干细胞捐献转运绿色通道。
县级以上职责
-/
def check_73a95ddf73e6_14 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照国家规定畅通人体器官（组织）、造血干细胞捐献转运绿色通道", false⟩
theorem rule_73a95ddf73e6_14 (xs : List Entry) :
    review check_73a95ddf73e6_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a95ddf73e6_14 x :=
  witness _ _
example : tests check_73a95ddf73e6_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十一条（节选）　县级以上地方人民政府应当建立红十字会绩效考评和问责机制，严格实行责任追究。
县级以上职责
-/
def check_73a95ddf73e6_21 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立红十字会绩效考评和问责机制，严格实行责任追究", false⟩
theorem rule_73a95ddf73e6_21 (xs : List Entry) :
    review check_73a95ddf73e6_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a95ddf73e6_21 x :=
  witness _ _
example : tests check_73a95ddf73e6_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当设置统计工作岗位，配备与统计任务相适应的专职或者兼职统计人员，履行统计职责，在统计业务上受上级人民政府统计机构领导。
乡镇和街道职责
-/
def check_94ec5413429e_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "设置统计工作岗位，配备与统计任务相适应的专职或者兼职统计人员，履行统计职责，在统计业务上受上级人民政府统计机构领导", false⟩
theorem rule_94ec5413429e_11 (xs : List Entry) :
    review check_94ec5413429e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ec5413429e_11 x :=
  witness _ _
example : tests check_94ec5413429e_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第二十七条（节选）　县级以上地方人民政府有关部门应当及时向本级人民政府统计机构移送有关涉嫌统计违法行为的材料，积极协助查处统计违法案件。
县级以上职责
-/
def check_94ec5413429e_27 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "及时向本级人民政府统计机构移送有关涉嫌统计违法行为的材料，积极协助查处统计违法案件", false⟩
theorem rule_94ec5413429e_27 (xs : List Entry) :
    review check_94ec5413429e_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94ec5413429e_27 x :=
  witness _ _
example : tests check_94ec5413429e_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第二十二条（节选）　县级以上地方人民政府应当推动既有建筑绿色改造，编制改造计划并组织实施。
县级以上职责
-/
def check_86fe564a3c5e_22 : Rule := ⟨.countyUp, "县级以上地方人民政府", "推动既有建筑绿色改造，编制改造计划并组织实施", false⟩
theorem rule_86fe564a3c5e_22 (xs : List Entry) :
    review check_86fe564a3c5e_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fe564a3c5e_22 x :=
  witness _ _
example : tests check_86fe564a3c5e_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十一条（节选）　县级以上地方人民政府住房和城乡建设主管部门应当推进建筑信息模型数据在城市信息模型平台汇聚和应用。
县级以上职责
-/
def check_86fe564a3c5e_31 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设主管部门", "推进建筑信息模型数据在城市信息模型平台汇聚和应用", false⟩
theorem rule_86fe564a3c5e_31 (xs : List Entry) :
    review check_86fe564a3c5e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fe564a3c5e_31 x :=
  witness _ _
example : tests check_86fe564a3c5e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十四条（节选）　县级以上地方人民政府住房和城乡建设、农业农村等有关部门应当加强对农村民用建筑建设的指导和服务，编制技术导则或者设计图集，并向社会公布。
县级以上职责
-/
def check_86fe564a3c5e_34 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设、农业农村等有关部门", "加强对农村民用建筑建设的指导和服务，编制技术导则或者设计图集，并向社会公布", false⟩
theorem rule_86fe564a3c5e_34 (xs : List Entry) :
    review check_86fe564a3c5e_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fe564a3c5e_34 x :=
  witness _ _
example : tests check_86fe564a3c5e_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第七条（节选）　乡（镇）人民政府和街道办事处应当确定专门人员负责老年人权益保障工作，并提供必要的工作条件。
乡镇和街道职责
-/
def check_852b3b54a213_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "确定专门人员负责老年人权益保障工作，并提供必要的工作条件", false⟩
theorem rule_852b3b54a213_7 (xs : List Entry) :
    review check_852b3b54a213_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_7 x :=
  witness _ _
example : tests check_852b3b54a213_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十五条（节选）　县级以上地方人民政府应当向老年人提供公共交通免费出行或者补贴。
县级以上职责
-/
def check_852b3b54a213_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "向老年人提供公共交通免费出行或者补贴", false⟩
theorem rule_852b3b54a213_25 (xs : List Entry) :
    review check_852b3b54a213_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_25 x :=
  witness _ _
example : tests check_852b3b54a213_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十条（节选）　县级以上地方人民政府应当建立养老服务需求和养老服务质量评估制度，推进养老服务规范化、标准化建设。
县级以上职责
-/
def check_852b3b54a213_40 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立养老服务需求和养老服务质量评估制度，推进养老服务规范化、标准化建设", false⟩
theorem rule_852b3b54a213_40 (xs : List Entry) :
    review check_852b3b54a213_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_40 x :=
  witness _ _
example : tests check_852b3b54a213_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第四十八条（节选）　地方各级人民政府应当提高护理型床位占养老床位总数的比例，扶持养老机构增加护理型床位，逐步将家庭经济困难的失能老年人的养老床位费纳入医保结算。
各级职责
-/
def check_852b3b54a213_48 : Rule := ⟨.localLevels, "地方各级人民政府", "提高护理型床位占养老床位总数的比例，扶持养老机构增加护理型床位，逐步将家庭经济困难的失能老年人的养老床位费纳入医保结算", false⟩
theorem rule_852b3b54a213_48 (xs : List Entry) :
    review check_852b3b54a213_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_48 x :=
  witness _ _
example : tests check_852b3b54a213_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十四条（节选）　地方各级人民政府应当提高审批效率，优化投资环境。
各级职责
-/
def check_852b3b54a213_54 : Rule := ⟨.localLevels, "地方各级人民政府", "提高审批效率，优化投资环境", false⟩
theorem rule_852b3b54a213_54 (xs : List Entry) :
    review check_852b3b54a213_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_54 x :=
  witness _ _
example : tests check_852b3b54a213_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十六条（节选）　县级以上地方人民政府应当加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，并在公共场所设立无障碍标识，推进建成的多层住宅、公共场所加装电梯。
县级以上职责
-/
def check_852b3b54a213_56 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，并在公共场所设立无障碍标识，推进建成的多层住宅、公共场所加装电梯", false⟩
theorem rule_852b3b54a213_56 (xs : List Entry) :
    review check_852b3b54a213_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_852b3b54a213_56 x :=
  witness _ _
example : tests check_852b3b54a213_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第十一条（节选）　县级以上地方人民政府住房和城乡建设主管部门应当全面执行国家和省有关建筑节能标准，组织开展建筑能耗调查统计、评价分析、监测、公示等工作，推进建筑能源利用效率测评和标识，实施建筑能耗定额管理。
县级以上职责
-/
def check_d3d7983851b4_11 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设主管部门", "全面执行国家和省有关建筑节能标准，组织开展建筑能耗调查统计、评价分析、监测、公示等工作，推进建筑能源利用效率测评和标识，实施建筑能耗定额管理", false⟩
theorem rule_d3d7983851b4_11 (xs : List Entry) :
    review check_d3d7983851b4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3d7983851b4_11 x :=
  witness _ _
example : tests check_d3d7983851b4_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第十四条（节选）　县级以上地方人民政府农业、林业、水利、渔业等主管部门应当加强有关节能产品、技术的推广应用，按照国家规定淘汰高耗能落后的设备和工艺。
县级以上职责
-/
def check_d3d7983851b4_14 : Rule := ⟨.countyUp, "县级以上地方人民政府农业、林业、水利、渔业等主管部门", "加强有关节能产品、技术的推广应用，按照国家规定淘汰高耗能落后的设备和工艺", false⟩
theorem rule_d3d7983851b4_14 (xs : List Entry) :
    review check_d3d7983851b4_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3d7983851b4_14 x :=
  witness _ _
example : tests check_d3d7983851b4_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第二十五条（节选）　县级以上地方人民政府住房和城乡建设主管部门应当会同有关部门制定既有建筑节能和城市照明节能改造计划，明确改造的范围、要求和项目实施单位，报本级人民政府批准后执行。
县级以上职责
-/
def check_d3d7983851b4_25 : Rule := ⟨.countyUp, "县级以上地方人民政府住房和城乡建设主管部门", "会同有关部门制定既有建筑节能和城市照明节能改造计划，明确改造的范围、要求和项目实施单位，报本级人民政府批准后执行", false⟩
theorem rule_d3d7983851b4_25 (xs : List Entry) :
    review check_d3d7983851b4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3d7983851b4_25 x :=
  witness _ _
example : tests check_d3d7983851b4_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第五条（节选）　县级以上地方人民政府有关业务主管部门应当协同财政、价格主管部门对行政事业性收费进行监督管理。
县级以上职责
-/
def check_f3d71c1a3787_5 : Rule := ⟨.countyUp, "县级以上地方人民政府有关业务主管部门", "协同财政、价格主管部门对行政事业性收费进行监督管理", false⟩
theorem rule_f3d71c1a3787_5 (xs : List Entry) :
    review check_f3d71c1a3787_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3d71c1a3787_5 x :=
  witness _ _
example : tests check_f3d71c1a3787_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十八条（节选）　县级以上地方人民政府财政、价格主管部门应当建立收费单位情况和收支状况年度报告制度。
县级以上职责
-/
def check_f3d71c1a3787_18 : Rule := ⟨.countyUp, "县级以上地方人民政府财政、价格主管部门", "建立收费单位情况和收支状况年度报告制度", false⟩
theorem rule_f3d71c1a3787_18 (xs : List Entry) :
    review check_f3d71c1a3787_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3d71c1a3787_18 x :=
  witness _ _
example : tests check_f3d71c1a3787_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十一条（节选）　县级以上地方人民政府财政主管部门应当合理核定行政事业性收费执收成本，保障执收单位履行职能必要的支出。
县级以上职责
-/
def check_f3d71c1a3787_21 : Rule := ⟨.countyUp, "县级以上地方人民政府财政主管部门", "合理核定行政事业性收费执收成本，保障执收单位履行职能必要的支出", false⟩
theorem rule_f3d71c1a3787_21 (xs : List Entry) :
    review check_f3d71c1a3787_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f3d71c1a3787_21 x :=
  witness _ _
example : tests check_f3d71c1a3787_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十条（节选）　县级以上地方人民政府应当对本级行政执法机关的行政检查活动予以指导、协调，避免重复检查和多头检查。
县级以上职责
-/
def check_10af3cef6da8_40 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对本级行政执法机关的行政检查活动予以指导、协调，避免重复检查和多头检查", false⟩
theorem rule_10af3cef6da8_40 (xs : List Entry) :
    review check_10af3cef6da8_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10af3cef6da8_40 x :=
  witness _ _
example : tests check_10af3cef6da8_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十一条（节选）　县级以上地方人民政府应当组织对现有城镇污水管网开展全面排查，建立落实城市污水管网周期排查检测评估制度。
县级以上职责
-/
def check_c69bb6a47609_31 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织对现有城镇污水管网开展全面排查，建立落实城市污水管网周期排查检测评估制度", false⟩
theorem rule_c69bb6a47609_31 (xs : List Entry) :
    review check_c69bb6a47609_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c69bb6a47609_31 x :=
  witness _ _
example : tests check_c69bb6a47609_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第五条（节选）　县级以上地方人民政府应当将防洪工程设施建设纳入国民经济和社会发展计划，依靠科技建立并完善洪水预警报系统、防洪指挥决策系统等非工程体系。
县级以上职责
-/
def check_f0948cd3f72e_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将防洪工程设施建设纳入国民经济和社会发展计划，依靠科技建立并完善洪水预警报系统、防洪指挥决策系统等非工程体系", false⟩
theorem rule_f0948cd3f72e_5 (xs : List Entry) :
    review check_f0948cd3f72e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0948cd3f72e_5 x :=
  witness _ _
example : tests check_f0948cd3f72e_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十六条（节选）　县级以上地方各级人民政府应当按照分级管理的原则，责成有关单位对病险水库、水闸采取除险加固措施，限期消除险工隐患。
县级以上职责
-/
def check_f0948cd3f72e_16 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "按照分级管理的原则，责成有关单位对病险水库、水闸采取除险加固措施，限期消除险工隐患", false⟩
theorem rule_f0948cd3f72e_16 (xs : List Entry) :
    review check_f0948cd3f72e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0948cd3f72e_16 x :=
  witness _ _
example : tests check_f0948cd3f72e_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十八条（节选）　县级以上地方各级人民政府应当采取措施加强对洪水预警报系统等防洪减灾非工程体系的管理和保护。
县级以上职责
-/
def check_f0948cd3f72e_18 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "采取措施加强对洪水预警报系统等防洪减灾非工程体系的管理和保护", false⟩
theorem rule_f0948cd3f72e_18 (xs : List Entry) :
    review check_f0948cd3f72e_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0948cd3f72e_18 x :=
  witness _ _
example : tests check_f0948cd3f72e_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定人员负责防震减灾日常工作。
乡镇和街道职责
-/
def check_184ed64d7549_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员负责防震减灾日常工作", false⟩
theorem rule_184ed64d7549_6 (xs : List Entry) :
    review check_184ed64d7549_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_184ed64d7549_6 x :=
  witness _ _
example : tests check_184ed64d7549_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第七条（节选）　县级以上地方人民政府有关部门应当根据防震减灾规划编制年度计划，保障防震减灾规划的执行。
县级以上职责
-/
def check_184ed64d7549_7 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "根据防震减灾规划编制年度计划，保障防震减灾规划的执行", false⟩
theorem rule_184ed64d7549_7 (xs : List Entry) :
    review check_184ed64d7549_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_184ed64d7549_7 x :=
  witness _ _
example : tests check_184ed64d7549_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十一条（节选）　县级以上地方人民政府教育行政管理部门应当将防震减灾知识纳入中小学生安全教育内容。
县级以上职责
-/
def check_184ed64d7549_31 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政管理部门", "将防震减灾知识纳入中小学生安全教育内容", false⟩
theorem rule_184ed64d7549_31 (xs : List Entry) :
    review check_184ed64d7549_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_184ed64d7549_31 x :=
  witness _ _
example : tests check_184ed64d7549_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十三条（节选）　县级以上地方人民政府应当组织有关部门定期对应急预案的制定、修订和落实情况进行监督检查。
县级以上职责
-/
def check_184ed64d7549_33 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门定期对应急预案的制定、修订和落实情况进行监督检查", false⟩
theorem rule_184ed64d7549_33 (xs : List Entry) :
    review check_184ed64d7549_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_184ed64d7549_33 x :=
  witness _ _
example : tests check_184ed64d7549_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第三条（节选）　县级以上地方人民政府应当建立由政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会和关心下一代工作委员会等单位共同参与的预防未成年人犯罪工作协调机制，加强统筹协调，督促各有关部门和单位依法履行预防未成年人犯罪工作职责，研究解决预防未成年人犯罪工作中的重大问题。
县级以上职责
-/
def check_9e5c80193a1b_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立由政府有关部门、人民检察院、人民法院、共产主义青年团、妇女联合会和关心下一代工作委员会等单位共同参与的预防未成年人犯罪工作协调机制，加强统筹协调，督促各有关部门和单位依法履行预防未成年人犯罪工作职责，研究解决预防未成年人犯罪工作中的重大问题", false⟩
theorem rule_9e5c80193a1b_3 (xs : List Entry) :
    review check_9e5c80193a1b_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e5c80193a1b_3 x :=
  witness _ _
example : tests check_9e5c80193a1b_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第四条（节选）　地方各级人民政府及其有关部门、人民检察院、人民法院应当加强预防未成年人犯罪工作支持体系建设，培育、引导和规范社会工作服务机构等社会组织、社会工作者、志愿者参与预防未成年人犯罪工作。
各级职责
-/
def check_9e5c80193a1b_4 : Rule := ⟨.localLevels, "地方各级人民政府及其有关部门、人民检察院、人民法院", "加强预防未成年人犯罪工作支持体系建设，培育、引导和规范社会工作服务机构等社会组织、社会工作者、志愿者参与预防未成年人犯罪工作", false⟩
theorem rule_9e5c80193a1b_4 (xs : List Entry) :
    review check_9e5c80193a1b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e5c80193a1b_4 x :=
  witness _ _
example : tests check_9e5c80193a1b_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第七条（节选）　县级以上地方人民政府、人民检察院、人民法院应当加强预防未成年人犯罪工作信息化建设，提高科学研判、分级分类干预处置的能力和水平，依法做好隐患排查和犯罪预警等工作。
县级以上职责
-/
def check_9e5c80193a1b_7 : Rule := ⟨.countyUp, "县级以上地方人民政府、人民检察院、人民法院", "加强预防未成年人犯罪工作信息化建设，提高科学研判、分级分类干预处置的能力和水平，依法做好隐患排查和犯罪预警等工作", false⟩
theorem rule_9e5c80193a1b_7 (xs : List Entry) :
    review check_9e5c80193a1b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e5c80193a1b_7 x :=
  witness _ _
example : tests check_9e5c80193a1b_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好风景名胜区有关管理工作。
乡镇和街道职责
-/
def check_73e408255b19_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好风景名胜区有关管理工作", false⟩
theorem rule_73e408255b19_5 (xs : List Entry) :
    review check_73e408255b19_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73e408255b19_5 x :=
  witness _ _
example : tests check_73e408255b19_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第八条（节选）　县级以上地方人民政府应当组织对本行政区域内的风景名胜资源进行普查，确定资源状况、特点及价值，并组织做好风景名胜区的申请设立工作。
县级以上职责
-/
def check_73e408255b19_8 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织对本行政区域内的风景名胜资源进行普查，确定资源状况、特点及价值，并组织做好风景名胜区的申请设立工作", false⟩
theorem rule_73e408255b19_8 (xs : List Entry) :
    review check_73e408255b19_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73e408255b19_8 x :=
  witness _ _
example : tests check_73e408255b19_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十四条（节选）　县级以上地方人民政府应当制定措施，鼓励食用农产品生产基地、冷链物流企业、食用农产品集中交易市场、大型食品生产经营企业建立冷链物流网络。
县级以上职责
-/
def check_13c31f72871c_44 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定措施，鼓励食用农产品生产基地、冷链物流企业、食用农产品集中交易市场、大型食品生产经营企业建立冷链物流网络", false⟩
theorem rule_13c31f72871c_44 (xs : List Entry) :
    review check_13c31f72871c_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13c31f72871c_44 x :=
  witness _ _
example : tests check_13c31f72871c_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六十条（节选）　乡（镇）人民政府、街道办事处应当在划定的食品摊贩临时经营区域设置标志牌，明确场地管理者。
乡镇和街道职责
-/
def check_13c31f72871c_60 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在划定的食品摊贩临时经营区域设置标志牌，明确场地管理者", false⟩
theorem rule_13c31f72871c_60 (xs : List Entry) :
    review check_13c31f72871c_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13c31f72871c_60 x :=
  witness _ _
example : tests check_13c31f72871c_60 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六十七条（节选）　乡（镇）人民政府、街道办事处应当将登记信息报送所在地县级人民政府食品安全监督管理部门、市容环境卫生主管部门。
乡镇和街道职责
-/
def check_13c31f72871c_67 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将登记信息报送所在地县级人民政府食品安全监督管理部门、市容环境卫生主管部门", false⟩
theorem rule_13c31f72871c_67 (xs : List Entry) :
    review check_13c31f72871c_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13c31f72871c_67 x :=
  witness _ _
example : tests check_13c31f72871c_67 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十五条（节选）　县级以上地方人民政府食品安全监督管理、粮食等行政部门应当加强对酒类、食用盐、粮食等生产经营活动的监督管理，依法查处使用工业酒精、工业盐、被污染或者发霉变质的原粮等进行食品生产经营活动。
县级以上职责
-/
def check_13c31f72871c_85 : Rule := ⟨.countyUp, "县级以上地方人民政府食品安全监督管理、粮食等行政部门", "加强对酒类、食用盐、粮食等生产经营活动的监督管理，依法查处使用工业酒精、工业盐、被污染或者发霉变质的原粮等进行食品生产经营活动", false⟩
theorem rule_13c31f72871c_85 (xs : List Entry) :
    review check_13c31f72871c_85 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13c31f72871c_85 x :=
  witness _ _
example : tests check_13c31f72871c_85 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

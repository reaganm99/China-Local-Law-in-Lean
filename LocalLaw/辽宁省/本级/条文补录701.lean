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

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第五条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，建立考核评价制度、年度工作报告制度和监督检查制度，协调解决工作中的重大问题。
各级职责
-/
def check_eb0bbe4c8b6d_5 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，建立考核评价制度、年度工作报告制度和监督检查制度，协调解决工作中的重大问题", false⟩
theorem rule_eb0bbe4c8b6d_5 (xs : List Entry) :
    review check_eb0bbe4c8b6d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb0bbe4c8b6d_5 x :=
  witness _ _
example : tests check_eb0bbe4c8b6d_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第二十四条（节选）　各级人民政府应当推进职业教育和继续教育，加强物业服务、家政服务、文化艺术、乡土技艺等技能培训，培养种植养殖、经营管理、电子商务、文化旅游等方面的高素质农民和农村实用人才、创新创业带头人。
各级职责
-/
def check_eb0bbe4c8b6d_24 : Rule := ⟨.localLevels, "各级人民政府", "推进职业教育和继续教育，加强物业服务、家政服务、文化艺术、乡土技艺等技能培训，培养种植养殖、经营管理、电子商务、文化旅游等方面的高素质农民和农村实用人才、创新创业带头人", false⟩
theorem rule_eb0bbe4c8b6d_24 (xs : List Entry) :
    review check_eb0bbe4c8b6d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb0bbe4c8b6d_24 x :=
  witness _ _
example : tests check_eb0bbe4c8b6d_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
原文节选
第四十七条（节选）　各级人民政府应当有序推进农村集体经营性建设用地入市改革，健全土地增值收益分配机制。
各级职责
-/
def check_eb0bbe4c8b6d_47 : Rule := ⟨.localLevels, "各级人民政府", "有序推进农村集体经营性建设用地入市改革，健全土地增值收益分配机制", false⟩
theorem rule_eb0bbe4c8b6d_47 (xs : List Entry) :
    review check_eb0bbe4c8b6d_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb0bbe4c8b6d_47 x :=
  witness _ _
example : tests check_eb0bbe4c8b6d_47 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好人力资源市场相关工作。
乡镇和街道职责
-/
def check_7dddee3249dd_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好人力资源市场相关工作", false⟩
theorem rule_7dddee3249dd_4 (xs : List Entry) :
    review check_7dddee3249dd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dddee3249dd_4 x :=
  witness _ _
example : tests check_7dddee3249dd_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十六条（节选）　任何单位和个人不得出具或者使用不真实、不合法的原始凭证。
普遍禁止
-/
def check_b2252afcbf85_16 : Rule := ⟨.publicActors, "任何单位和个人", "出具或者使用不真实、不合法的原始凭证", true⟩
theorem rule_b2252afcbf85_16 (xs : List Entry) :
    review check_b2252afcbf85_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2252afcbf85_16 x :=
  witness _ _
example : tests check_b2252afcbf85_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十二条（节选）　任何单位或者个人不得擅自改变居住区内公共体育设施的使用功能。
普遍禁止
-/
def check_8524f5f043c9_22 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自改变居住区内公共体育设施的使用功能", true⟩
theorem rule_8524f5f043c9_22 (xs : List Entry) :
    review check_8524f5f043c9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8524f5f043c9_22 x :=
  witness _ _
example : tests check_8524f5f043c9_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当将全民健身工作纳入公共服务体系建设，建立体育健身辅导站（点）等基层全民健身服务场所，为辖区内的全民健身活动提供保障。
乡镇和街道职责
-/
def check_8524f5f043c9_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将全民健身工作纳入公共服务体系建设，建立体育健身辅导站（点）等基层全民健身服务场所，为辖区内的全民健身活动提供保障", false⟩
theorem rule_8524f5f043c9_30 (xs : List Entry) :
    review check_8524f5f043c9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8524f5f043c9_30 x :=
  witness _ _
example : tests check_8524f5f043c9_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第四条（节选）　任何单位和个人不得利用技防系统侵犯公民、法人和其他组织的合法权益。
普遍禁止
-/
def check_e126017d3aba_4 : Rule := ⟨.publicActors, "任何单位和个人", "利用技防系统侵犯公民、法人和其他组织的合法权益", true⟩
theorem rule_e126017d3aba_4 (xs : List Entry) :
    review check_e126017d3aba_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e126017d3aba_4 x :=
  witness _ _
example : tests check_e126017d3aba_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第十二条（节选）　县级以上人民政府及其公安、交通等行政部门应当为农业机械跨行政区域作业提供通行便利，维护交通秩序，保障农业机械运行安全。
县级以上职责
-/
def check_fe950581c609_12 : Rule := ⟨.countyUp, "县级以上人民政府及其公安、交通等行政部门", "为农业机械跨行政区域作业提供通行便利，维护交通秩序，保障农业机械运行安全", false⟩
theorem rule_fe950581c609_12 (xs : List Entry) :
    review check_fe950581c609_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe950581c609_12 x :=
  witness _ _
example : tests check_fe950581c609_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将反家庭暴力工作纳入网格化服务管理内容，做好本辖区内家庭暴力的预防、处置、受害人救助等相关工作。
乡镇和街道职责
-/
def check_d7cc887e46a1_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将反家庭暴力工作纳入网格化服务管理内容，做好本辖区内家庭暴力的预防、处置、受害人救助等相关工作", false⟩
theorem rule_d7cc887e46a1_4 (xs : List Entry) :
    review check_d7cc887e46a1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7cc887e46a1_4 x :=
  witness _ _
example : tests check_d7cc887e46a1_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当组织公安派出所、司法所、基层妇女联合会及时排查化解家庭矛盾纠纷，确定重点工作对象，预防家庭暴力的发生。
乡镇和街道职责
-/
def check_d7cc887e46a1_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织公安派出所、司法所、基层妇女联合会及时排查化解家庭矛盾纠纷，确定重点工作对象，预防家庭暴力的发生", false⟩
theorem rule_d7cc887e46a1_10 (xs : List Entry) :
    review check_d7cc887e46a1_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7cc887e46a1_10 x :=
  witness _ _
example : tests check_d7cc887e46a1_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责，依法做好固体废物污染环境防治工作。
乡镇和街道职责
-/
def check_4ccffeecb6d9_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责，依法做好固体废物污染环境防治工作", false⟩
theorem rule_4ccffeecb6d9_4 (xs : List Entry) :
    review check_4ccffeecb6d9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ccffeecb6d9_4 x :=
  witness _ _
example : tests check_4ccffeecb6d9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十八条（节选）　任何单位和个人不得强制供热单位和用户投保。
普遍禁止
-/
def check_0020b69fd860_28 : Rule := ⟨.publicActors, "任何单位和个人", "强制供热单位和用户投保", true⟩
theorem rule_0020b69fd860_28 (xs : List Entry) :
    review check_0020b69fd860_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0020b69fd860_28 x :=
  witness _ _
example : tests check_0020b69fd860_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十二条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志。
普遍禁止
-/
def check_0020b69fd860_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施和供热安全警示识别标志", true⟩
theorem rule_0020b69fd860_32 (xs : List Entry) :
    review check_0020b69fd860_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0020b69fd860_32 x :=
  witness _ _
example : tests check_0020b69fd860_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助做好燃气管理相关工作。
乡镇和街道职责
-/
def check_94644be9d427_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好燃气管理相关工作", false⟩
theorem rule_94644be9d427_3 (xs : List Entry) :
    review check_94644be9d427_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94644be9d427_3 x :=
  witness _ _
example : tests check_94644be9d427_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第三十九条（节选）　任何单位和个人不得强制燃气经营者和燃气用户投保。
普遍禁止
-/
def check_94644be9d427_39 : Rule := ⟨.publicActors, "任何单位和个人", "强制燃气经营者和燃气用户投保", true⟩
theorem rule_94644be9d427_39 (xs : List Entry) :
    review check_94644be9d427_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94644be9d427_39 x :=
  witness _ _
example : tests check_94644be9d427_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第七条（节选）　任何单位和个人不得损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志。
普遍禁止
-/
def check_0d76753d5ac8_7 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动水源保护区及准保护区地理界标、警示标志", true⟩
theorem rule_0d76753d5ac8_7 (xs : List Entry) :
    review check_0d76753d5ac8_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d76753d5ac8_7 x :=
  witness _ _
example : tests check_0d76753d5ac8_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当配合教育主管部门做好相关工作。
乡镇和街道职责
-/
def check_c9f258317277_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合教育主管部门做好相关工作", false⟩
theorem rule_c9f258317277_4 (xs : List Entry) :
    review check_c9f258317277_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9f258317277_4 x :=
  witness _ _
example : tests check_c9f258317277_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第十四条（节选）　地方各级人民政府应当妥善安置由省人民政府确定的为本省作出突出贡献的退役运动员。
各级职责
-/
def check_2b8f86fdb8d7_14 : Rule := ⟨.localLevels, "地方各级人民政府", "妥善安置由省人民政府确定的为本省作出突出贡献的退役运动员", false⟩
theorem rule_2b8f86fdb8d7_14 (xs : List Entry) :
    review check_2b8f86fdb8d7_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b8f86fdb8d7_14 x :=
  witness _ _
example : tests check_2b8f86fdb8d7_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国促进科技成果转化法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f
原文节选
第四条（节选）　各级人民政府应当依法通过推广应用示范重大成套集成技术装备、政府采购以及政府购买服务等方式促进科技成果转化和创新产品的规模化应用。
各级职责
-/
def check_41c39ffe8a20_4 : Rule := ⟨.localLevels, "各级人民政府", "依法通过推广应用示范重大成套集成技术装备、政府采购以及政府购买服务等方式促进科技成果转化和创新产品的规模化应用", false⟩
theorem rule_41c39ffe8a20_4 (xs : List Entry) :
    review check_41c39ffe8a20_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41c39ffe8a20_4 x :=
  witness _ _
example : tests check_41c39ffe8a20_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第七条（节选）　任何单位和个人不得平调、挪用、截留、私分或者以其他方式侵占。
普遍禁止
-/
def check_7ce4974ab7a9_7 : Rule := ⟨.publicActors, "任何单位和个人", "平调、挪用、截留、私分或者以其他方式侵占", true⟩
theorem rule_7ce4974ab7a9_7 (xs : List Entry) :
    review check_7ce4974ab7a9_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ce4974ab7a9_7 x :=
  witness _ _
example : tests check_7ce4974ab7a9_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二条（节选）　居民委员会、村民委员会应当协助人民政府及其有关部门做好未成年人保护工作，组织开展有益于未成年人身心健康的活动。
村居委员会职责
-/
def check_af323d6bc0c2_2 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府及其有关部门做好未成年人保护工作，组织开展有益于未成年人身心健康的活动", false⟩
theorem rule_af323d6bc0c2_2 (xs : List Entry) :
    review check_af323d6bc0c2_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af323d6bc0c2_2 x :=
  witness _ _
example : tests check_af323d6bc0c2_2 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十二条（节选）　任何单位和个人不得毁损、擅自占用无障碍设施或者改变无障碍设施的用途。
普遍禁止
-/
def check_2bc7a145b9b5_32 : Rule := ⟨.publicActors, "任何单位和个人", "毁损、擅自占用无障碍设施或者改变无障碍设施的用途", true⟩
theorem rule_2bc7a145b9b5_32 (xs : List Entry) :
    review check_2bc7a145b9b5_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2bc7a145b9b5_32 x :=
  witness _ _
example : tests check_2bc7a145b9b5_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第七条（节选）　县级以上人民政府应当按照法定标准，划定气象探测环境的保护范围，并纳入城市和村镇建设规划。
县级以上职责
-/
def check_65e28550e7d9_7 : Rule := ⟨.countyUp, "县级以上人民政府", "按照法定标准，划定气象探测环境的保护范围，并纳入城市和村镇建设规划", false⟩
theorem rule_65e28550e7d9_7 (xs : List Entry) :
    review check_65e28550e7d9_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65e28550e7d9_7 x :=
  witness _ _
example : tests check_65e28550e7d9_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第三条（节选）　各级人民政府应当按照兴利与除害并重、开发利用与保护管理并重的原则，加强水利的建设和管理。
各级职责
-/
def check_4f3523a4c652_3 : Rule := ⟨.localLevels, "各级人民政府", "按照兴利与除害并重、开发利用与保护管理并重的原则，加强水利的建设和管理", false⟩
theorem rule_4f3523a4c652_3 (xs : List Entry) :
    review check_4f3523a4c652_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f3523a4c652_3 x :=
  witness _ _
example : tests check_4f3523a4c652_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第三十九条（节选）　各级人民政府应当加强人才市场建设和人才流动的服务、管理等工作，建立健全科学技术工作者流动制度。
各级职责
-/
def check_6624395082bc_39 : Rule := ⟨.localLevels, "各级人民政府", "加强人才市场建设和人才流动的服务、管理等工作，建立健全科学技术工作者流动制度", false⟩
theorem rule_6624395082bc_39 (xs : List Entry) :
    review check_6624395082bc_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6624395082bc_39 x :=
  witness _ _
example : tests check_6624395082bc_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门、精神文明建设工作机构应当深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程。
县级以上职责
-/
def check_20b8f0a91543_23 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、精神文明建设工作机构", "深化群众性精神文明创建活动，将社会公德、职业道德、家庭美德、个人品德建设贯穿文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动全过程", false⟩
theorem rule_20b8f0a91543_23 (xs : List Entry) :
    review check_20b8f0a91543_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20b8f0a91543_23 x :=
  witness _ _
example : tests check_20b8f0a91543_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第二条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_444f7ceef8f3_2 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_444f7ceef8f3_2 (xs : List Entry) :
    review check_444f7ceef8f3_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_444f7ceef8f3_2 x :=
  witness _ _
example : tests check_444f7ceef8f3_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第五条（节选）　居（村）民委员会应当协助政府有关部门做好母婴保健工作。
村居委员会职责
-/
def check_e4c371b8f299_5 : Rule := ⟨.committees, "居（村）民委员会", "协助政府有关部门做好母婴保健工作", false⟩
theorem rule_e4c371b8f299_5 (xs : List Entry) :
    review check_e4c371b8f299_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4c371b8f299_5 x :=
  witness _ _
example : tests check_e4c371b8f299_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第十四条（节选）　乡(镇)人民政府、街道办事处应当确定人员，做好气象灾害监测设施、预警信息传播设施的日常维护，协助气象主管机构和相关部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_bb2b6795256d_14 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "确定人员，做好气象灾害监测设施、预警信息传播设施的日常维护，协助气象主管机构和相关部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_bb2b6795256d_14 (xs : List Entry) :
    review check_bb2b6795256d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb2b6795256d_14 x :=
  witness _ _
example : tests check_bb2b6795256d_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第二十一条（节选）　任何单位和个人不得拒绝、阻碍水产苗种执法人员依法执行公务。
普遍禁止
-/
def check_24cfc3f36006_21 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍水产苗种执法人员依法执行公务", true⟩
theorem rule_24cfc3f36006_21 (xs : List Entry) :
    review check_24cfc3f36006_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_24cfc3f36006_21 x :=
  witness _ _
example : tests check_24cfc3f36006_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当根据法律、法规的规定和上级人民政府的要求，开展水污染防治工作。
乡镇和街道职责
-/
def check_759fe2726129_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据法律、法规的规定和上级人民政府的要求，开展水污染防治工作", false⟩
theorem rule_759fe2726129_5 (xs : List Entry) :
    review check_759fe2726129_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_759fe2726129_5 x :=
  witness _ _
example : tests check_759fe2726129_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第三十五条（节选）　任何单位和个人不得损毁、涂改或者擅自移动水源保护区地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_759fe2726129_35 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动水源保护区地理界标、警示标志和隔离防护设施", true⟩
theorem rule_759fe2726129_35 (xs : List Entry) :
    review check_759fe2726129_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_759fe2726129_35 x :=
  witness _ _
example : tests check_759fe2726129_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十八条（节选）　任何单位和个人不得擅自裁弯取直、改变河道岸线或者填堵、缩窄、硬化河道。
普遍禁止
-/
def check_5f86fcfe0080_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自裁弯取直、改变河道岸线或者填堵、缩窄、硬化河道", true⟩
theorem rule_5f86fcfe0080_18 (xs : List Entry) :
    review check_5f86fcfe0080_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f86fcfe0080_18 x :=
  witness _ _
example : tests check_5f86fcfe0080_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当协助法律援助机构开展法律援助工作。
乡镇和街道职责
-/
def check_0d78b7c20544_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助法律援助机构开展法律援助工作", false⟩
theorem rule_0d78b7c20544_3 (xs : List Entry) :
    review check_0d78b7c20544_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0d78b7c20544_3 x :=
  witness _ _
example : tests check_0d78b7c20544_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四条（节选）　各级人民政府应当将消防工作所需经费纳入本级财政预算。
各级职责
-/
def check_7de84bb45287_4 : Rule := ⟨.localLevels, "各级人民政府", "将消防工作所需经费纳入本级财政预算", false⟩
theorem rule_7de84bb45287_4 (xs : List Entry) :
    review check_7de84bb45287_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7de84bb45287_4 x :=
  witness _ _
example : tests check_7de84bb45287_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第十二条（节选）　村（居）民委员会应当开展群众性消防工作，确定消防安全管理人，组织制定防火安全公约，协助开展消防宣传教育，进行防火安全检查。
村居委员会职责
-/
def check_7de84bb45287_12 : Rule := ⟨.committees, "村（居）民委员会", "开展群众性消防工作，确定消防安全管理人，组织制定防火安全公约，协助开展消防宣传教育，进行防火安全检查", false⟩
theorem rule_7de84bb45287_12 (xs : List Entry) :
    review check_7de84bb45287_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7de84bb45287_12 x :=
  witness _ _
example : tests check_7de84bb45287_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2
原文节选
第十条（节选）　任何单位和个人不得伪造、涂改、出租、出借、倒卖《清真食品生产经营许可证》和统一清真标志。
普遍禁止
-/
def check_1fad915e71b0_10 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改、出租、出借、倒卖《清真食品生产经营许可证》和统一清真标志", true⟩
theorem rule_1fad915e71b0_10 (xs : List Entry) :
    review check_1fad915e71b0_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fad915e71b0_10 x :=
  witness _ _
example : tests check_1fad915e71b0_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好湿地保护相关工作，村民委员会、居民委员会予以协助。
乡镇和街道职责
-/
def check_bf7631348d3d_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好湿地保护相关工作，村民委员会、居民委员会予以协助", false⟩
theorem rule_bf7631348d3d_4 (xs : List Entry) :
    review check_bf7631348d3d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf7631348d3d_4 x :=
  witness _ _
example : tests check_bf7631348d3d_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第二十条（节选）　任何单位和个人不得破坏鸟类和水生生物的生存环境。
普遍禁止
-/
def check_bf7631348d3d_20 : Rule := ⟨.publicActors, "任何单位和个人", "破坏鸟类和水生生物的生存环境", true⟩
theorem rule_bf7631348d3d_20 (xs : List Entry) :
    review check_bf7631348d3d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf7631348d3d_20 x :=
  witness _ _
example : tests check_bf7631348d3d_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当做好宣传工作，定期组织杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动，消除孳生场所。
乡镇和街道职责
-/
def check_e67428e3329d_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好宣传工作，定期组织杀灭老鼠、苍蝇、蚊子、蟑螂等病媒生物的活动，消除孳生场所", false⟩
theorem rule_e67428e3329d_14 (xs : List Entry) :
    review check_e67428e3329d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e67428e3329d_14 x :=
  witness _ _
example : tests check_e67428e3329d_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第六条（节选）　居（村）民委员会应当协助街道办事处或者乡镇人民政府做好与物业管理有关的工作。
村居委员会职责
-/
def check_c717c743a0b1_6 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处或者乡镇人民政府做好与物业管理有关的工作", false⟩
theorem rule_c717c743a0b1_6 (xs : List Entry) :
    review check_c717c743a0b1_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c717c743a0b1_6 x :=
  witness _ _
example : tests check_c717c743a0b1_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当确定相应机构或者人员，配合有关行政部门做好生活饮用水的日常卫生管理工作。
乡镇和街道职责
-/
def check_cbdfd8f27e8b_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定相应机构或者人员，配合有关行政部门做好生活饮用水的日常卫生管理工作", false⟩
theorem rule_cbdfd8f27e8b_5 (xs : List Entry) :
    review check_cbdfd8f27e8b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbdfd8f27e8b_5 x :=
  witness _ _
example : tests check_cbdfd8f27e8b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第八条（节选）　任何单位和个人不得擅自使用、转让、出租电信网码号资源或者改变电信网码号资源的用途。
普遍禁止
-/
def check_d7c453eee350_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自使用、转让、出租电信网码号资源或者改变电信网码号资源的用途", true⟩
theorem rule_d7c453eee350_8 (xs : List Entry) :
    review check_d7c453eee350_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7c453eee350_8 x :=
  witness _ _
example : tests check_d7c453eee350_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第六条（节选）　任何单位和个人不得擅自变更经批准的电力发展规划。
普遍禁止
-/
def check_28c7987d7db7_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更经批准的电力发展规划", true⟩
theorem rule_28c7987d7db7_6 (xs : List Entry) :
    review check_28c7987d7db7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28c7987d7db7_6 x :=
  witness _ _
example : tests check_28c7987d7db7_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当协助做好电梯安全相关工作。
乡镇和街道职责
-/
def check_e5f1bc90fe6c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协助做好电梯安全相关工作", false⟩
theorem rule_e5f1bc90fe6c_4 (xs : List Entry) :
    review check_e5f1bc90fe6c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5f1bc90fe6c_4 x :=
  witness _ _
example : tests check_e5f1bc90fe6c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第十四条（节选）　任何单位和个人不得冒用或者使用伪造的定点屠宰标志牌和证书。
普遍禁止
-/
def check_c7178334f4ab_14 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的定点屠宰标志牌和证书", true⟩
theorem rule_c7178334f4ab_14 (xs : List Entry) :
    review check_c7178334f4ab_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7178334f4ab_14 x :=
  witness _ _
example : tests check_c7178334f4ab_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6
原文节选
第二十一条（节选）　任何单位和个人不得伪造、涂改、出租、出借或者转让肉品品质检验合格证、章、标识。
普遍禁止
-/
def check_c7178334f4ab_21 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改、出租、出借或者转让肉品品质检验合格证、章、标识", true⟩
theorem rule_c7178334f4ab_21 (xs : List Entry) :
    review check_c7178334f4ab_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7178334f4ab_21 x :=
  witness _ _
example : tests check_c7178334f4ab_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当按照国家有关规定，在社区戒毒、社区康复人员报到后及时与其签订社区戒毒、社区康复协议。
乡镇和街道职责
-/
def check_cb6b65fc9be5_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照国家有关规定，在社区戒毒、社区康复人员报到后及时与其签订社区戒毒、社区康复协议", false⟩
theorem rule_cb6b65fc9be5_27 (xs : List Entry) :
    review check_cb6b65fc9be5_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb6b65fc9be5_27 x :=
  witness _ _
example : tests check_cb6b65fc9be5_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第三十九条（节选）　各级人民政府及公安、司法行政、人力资源和社会保障等部门应当采取措施，加强对禁毒工作人员的职业保护和培训，防范和减少禁毒工作中的职业风险。
各级职责
-/
def check_cb6b65fc9be5_39 : Rule := ⟨.localLevels, "各级人民政府及公安、司法行政、人力资源和社会保障等部门", "采取措施，加强对禁毒工作人员的职业保护和培训，防范和减少禁毒工作中的职业风险", false⟩
theorem rule_cb6b65fc9be5_39 (xs : List Entry) :
    review check_cb6b65fc9be5_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb6b65fc9be5_39 x :=
  witness _ _
example : tests check_cb6b65fc9be5_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当确定人员负责应急管理工作。
乡镇和街道职责
-/
def check_d8ce8b1f2201_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定人员负责应急管理工作", false⟩
theorem rule_d8ce8b1f2201_4 (xs : List Entry) :
    review check_d8ce8b1f2201_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8ce8b1f2201_4 x :=
  witness _ _
example : tests check_d8ce8b1f2201_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十六条（节选）　居民委员会、村民委员会应当建立老年人家庭访问制度，定期走访老年人，了解老年人生活现状，为老年人提供帮助。
村居委员会职责
-/
def check_02b3454c6206_16 : Rule := ⟨.committees, "居民委员会、村民委员会", "建立老年人家庭访问制度，定期走访老年人，了解老年人生活现状，为老年人提供帮助", false⟩
theorem rule_02b3454c6206_16 (xs : List Entry) :
    review check_02b3454c6206_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_02b3454c6206_16 x :=
  witness _ _
example : tests check_02b3454c6206_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十三条（节选）　任何单位和个人不得擅自制、印或者伪造、盗用、倒卖计量器具检定印、证和许可证标志。
普遍禁止
-/
def check_f7b27afeea21_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自制、印或者伪造、盗用、倒卖计量器具检定印、证和许可证标志", true⟩
theorem rule_f7b27afeea21_13 (xs : List Entry) :
    review check_f7b27afeea21_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7b27afeea21_13 x :=
  witness _ _
example : tests check_f7b27afeea21_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十四条（节选）　任何单位和个人不得破坏检定封缄。
普遍禁止
-/
def check_f7b27afeea21_14 : Rule := ⟨.publicActors, "任何单位和个人", "破坏检定封缄", true⟩
theorem rule_f7b27afeea21_14 (xs : List Entry) :
    review check_f7b27afeea21_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7b27afeea21_14 x :=
  witness _ _
example : tests check_f7b27afeea21_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十九条（节选）　任何单位和个人不得利用他人样机申请试验。
普遍禁止
-/
def check_f7b27afeea21_19 : Rule := ⟨.publicActors, "任何单位和个人", "利用他人样机申请试验", true⟩
theorem rule_f7b27afeea21_19 (xs : List Entry) :
    review check_f7b27afeea21_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f7b27afeea21_19 x :=
  witness _ _
example : tests check_f7b27afeea21_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十三条（节选）　任何单位和个人不得强行为车主指定修理厂家。
普遍禁止
-/
def check_6d5bdf5144eb_33 : Rule := ⟨.publicActors, "任何单位和个人", "强行为车主指定修理厂家", true⟩
theorem rule_6d5bdf5144eb_33 (xs : List Entry) :
    review check_6d5bdf5144eb_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d5bdf5144eb_33 x :=
  witness _ _
example : tests check_6d5bdf5144eb_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第八条（节选）　各级人民政府应当支持邮政企业在乡镇设立邮政服务场所。
各级职责
-/
def check_d654b16c1caf_8 : Rule := ⟨.localLevels, "各级人民政府", "支持邮政企业在乡镇设立邮政服务场所", false⟩
theorem rule_d654b16c1caf_8 (xs : List Entry) :
    review check_d654b16c1caf_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d654b16c1caf_8 x :=
  witness _ _
example : tests check_d654b16c1caf_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当指定人员，在地震工作主管部门的指导下做好防震减灾的相关工作。
乡镇和街道职责
-/
def check_9b485d3d8e26_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员，在地震工作主管部门的指导下做好防震减灾的相关工作", false⟩
theorem rule_9b485d3d8e26_3 (xs : List Entry) :
    review check_9b485d3d8e26_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b485d3d8e26_3 x :=
  witness _ _
example : tests check_9b485d3d8e26_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第十七条（节选）　任何单位和个人不得制造、传播地震谣言。
普遍禁止
-/
def check_9b485d3d8e26_17 : Rule := ⟨.publicActors, "任何单位和个人", "制造、传播地震谣言", true⟩
theorem rule_9b485d3d8e26_17 (xs : List Entry) :
    review check_9b485d3d8e26_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b485d3d8e26_17 x :=
  witness _ _
example : tests check_9b485d3d8e26_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当支持、协助县市场监督管理部门及其派出机构依法开展食品安全监督管理工作，在村民委员会、居民委员会明确食品安全协管员。
乡镇和街道职责
-/
def check_7eb974fe22eb_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持、协助县市场监督管理部门及其派出机构依法开展食品安全监督管理工作，在村民委员会、居民委员会明确食品安全协管员", false⟩
theorem rule_7eb974fe22eb_6 (xs : List Entry) :
    review check_7eb974fe22eb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7eb974fe22eb_6 x :=
  witness _ _
example : tests check_7eb974fe22eb_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助组织实施黑土地保护工作，向农业生产经营者推广适宜其所经营耕地的保护、治理、修复和利用措施，督促农业生产经营者履行黑土地保护义务。
乡镇和街道职责
-/
def check_84b33b841b09_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助组织实施黑土地保护工作，向农业生产经营者推广适宜其所经营耕地的保护、治理、修复和利用措施，督促农业生产经营者履行黑土地保护义务", false⟩
theorem rule_84b33b841b09_4 (xs : List Entry) :
    review check_84b33b841b09_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84b33b841b09_4 x :=
  witness _ _
example : tests check_84b33b841b09_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第七条（节选）　任何单位和个人不得截留、挪用黑土地保护财政资金。
普遍禁止
-/
def check_84b33b841b09_7 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用黑土地保护财政资金", true⟩
theorem rule_84b33b841b09_7 (xs : List Entry) :
    review check_84b33b841b09_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84b33b841b09_7 x :=
  witness _ _
example : tests check_84b33b841b09_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

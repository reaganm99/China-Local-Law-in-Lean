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

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五条（节选）　居（村）民委员会应当支持、指导所辖物业管理区域业主、业主委员会依法开展物业管理自治活动，按照规定的职责实施物业管理相关工作。
村居委员会职责
-/
def check_b4d71d310d83_5 : Rule := ⟨.committees, "居（村）民委员会", "支持、指导所辖物业管理区域业主、业主委员会依法开展物业管理自治活动，按照规定的职责实施物业管理相关工作", false⟩
theorem rule_b4d71d310d83_5 (xs : List Entry) :
    review check_b4d71d310d83_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b4d71d310d83_5 x :=
  witness _ _
example : tests check_b4d71d310d83_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第八条（节选）　任何单位和个人不得强迫农民和农业生产经营组织购买其指定的农业机械产品。
普遍禁止
-/
def check_4c123555cc00_8 : Rule := ⟨.publicActors, "任何单位和个人", "强迫农民和农业生产经营组织购买其指定的农业机械产品", true⟩
theorem rule_4c123555cc00_8 (xs : List Entry) :
    review check_4c123555cc00_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c123555cc00_8 x :=
  witness _ _
example : tests check_4c123555cc00_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第十七条（节选）　各级人民政府应当增加对农村绿化的投入。
各级职责
-/
def check_c6b6ef9adba5_17 : Rule := ⟨.localLevels, "各级人民政府", "增加对农村绿化的投入", false⟩
theorem rule_c6b6ef9adba5_17 (xs : List Entry) :
    review check_c6b6ef9adba5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6b6ef9adba5_17 x :=
  witness _ _
example : tests check_c6b6ef9adba5_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十八条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标志牌。
普遍禁止
-/
def check_584f3ba643b1_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标志牌", true⟩
theorem rule_584f3ba643b1_38 (xs : List Entry) :
    review check_584f3ba643b1_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_584f3ba643b1_38 x :=
  witness _ _
example : tests check_584f3ba643b1_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六条（节选）　任何组织或者个人都应当遵守国土空间规划，服从规划管理。
普遍义务
-/
def check_b3a1bd18e58b_6 : Rule := ⟨.publicActors, "任何组织或者个人都", "遵守国土空间规划，服从规划管理", false⟩
theorem rule_b3a1bd18e58b_6 (xs : List Entry) :
    review check_b3a1bd18e58b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3a1bd18e58b_6 x :=
  witness _ _
example : tests check_b3a1bd18e58b_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十四条（节选）　各级人民政府应当加强对生态补偿的投入，鼓励社会力量参与生态保护。
各级职责
-/
def check_b3a1bd18e58b_34 : Rule := ⟨.localLevels, "各级人民政府", "加强对生态补偿的投入，鼓励社会力量参与生态保护", false⟩
theorem rule_b3a1bd18e58b_34 (xs : List Entry) :
    review check_b3a1bd18e58b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3a1bd18e58b_34 x :=
  witness _ _
example : tests check_b3a1bd18e58b_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十八条（节选）　任何单位和个人不得迟延、隐瞒、阻止网格事件报送。
普遍禁止
-/
def check_17b46ae77474_18 : Rule := ⟨.publicActors, "任何单位和个人", "迟延、隐瞒、阻止网格事件报送", true⟩
theorem rule_17b46ae77474_18 (xs : List Entry) :
    review check_17b46ae77474_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17b46ae77474_18 x :=
  witness _ _
example : tests check_17b46ae77474_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第六条（节选）　村（居）民委员会应当发挥公共卫生委员会作用，协助落实基层公共卫生服务相关工作。
村居委员会职责
-/
def check_13ec7d6d111d_6 : Rule := ⟨.committees, "村（居）民委员会", "发挥公共卫生委员会作用，协助落实基层公共卫生服务相关工作", false⟩
theorem rule_13ec7d6d111d_6 (xs : List Entry) :
    review check_13ec7d6d111d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13ec7d6d111d_6 x :=
  witness _ _
example : tests check_13ec7d6d111d_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十四条（节选）　村（居）民委员会应当协助镇（乡）人民政府、街道办事处，组织辖区单位、业主委员会、物业服务企业、志愿者、居民等，做好人员登记排查、居家健康观察服务保障、健康监测提示等相关工作，并及时收集、登记、核实、报送相关信息。
村居委员会职责
-/
def check_13ec7d6d111d_34 : Rule := ⟨.committees, "村（居）民委员会", "协助镇（乡）人民政府、街道办事处，组织辖区单位、业主委员会、物业服务企业、志愿者、居民等，做好人员登记排查、居家健康观察服务保障、健康监测提示等相关工作，并及时收集、登记、核实、报送相关信息", false⟩
theorem rule_13ec7d6d111d_34 (xs : List Entry) :
    review check_13ec7d6d111d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_13ec7d6d111d_34 x :=
  witness _ _
example : tests check_13ec7d6d111d_34 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当配合负有大气环境保护监督管理职责的部门做好本辖区内大气污染防治的相关工作。
乡镇和街道职责
-/
def check_32273f68a95a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合负有大气环境保护监督管理职责的部门做好本辖区内大气污染防治的相关工作", false⟩
theorem rule_32273f68a95a_5 (xs : List Entry) :
    review check_32273f68a95a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32273f68a95a_5 x :=
  witness _ _
example : tests check_32273f68a95a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三十八条（节选）　任何单位和个人不得擅自改装、拆除机动车排气污染控制装置。
普遍禁止
-/
def check_32273f68a95a_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、拆除机动车排气污染控制装置", true⟩
theorem rule_32273f68a95a_38 (xs : List Entry) :
    review check_32273f68a95a_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32273f68a95a_38 x :=
  witness _ _
example : tests check_32273f68a95a_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第八条（节选）　任何单位和个人不得改变配套学前教育设施的用途。
普遍禁止
-/
def check_7fec29b3729d_8 : Rule := ⟨.publicActors, "任何单位和个人", "改变配套学前教育设施的用途", true⟩
theorem rule_7fec29b3729d_8 (xs : List Entry) :
    review check_7fec29b3729d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fec29b3729d_8 x :=
  witness _ _
example : tests check_7fec29b3729d_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十五条（节选）　任何组织和个人不得利用宗教活动场所进行破坏国家统一、民族团结、社会安定、损害公民身体健康和妨碍国家教育制度等活动。
普遍禁止
-/
def check_674c77bc9eb8_15 : Rule := ⟨.publicActors, "任何组织和个人", "利用宗教活动场所进行破坏国家统一、民族团结、社会安定、损害公民身体健康和妨碍国家教育制度等活动", true⟩
theorem rule_674c77bc9eb8_15 (xs : List Entry) :
    review check_674c77bc9eb8_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_674c77bc9eb8_15 x :=
  witness _ _
example : tests check_674c77bc9eb8_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五十六条（节选）　任何单位和个人不得擅自设置建筑垃圾消纳场所和中转场所。
普遍禁止
-/
def check_df9634484fae_56 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置建筑垃圾消纳场所和中转场所", true⟩
theorem rule_df9634484fae_56 (xs : List Entry) :
    review check_df9634484fae_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df9634484fae_56 x :=
  witness _ _
example : tests check_df9634484fae_56 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第七条（节选）　各级人民政府及文物行政部门应当对志愿者开展文物保护点保护活动给予支持。
各级职责
-/
def check_d78dbc6c625a_7 : Rule := ⟨.localLevels, "各级人民政府及文物行政部门", "对志愿者开展文物保护点保护活动给予支持", false⟩
theorem rule_d78dbc6c625a_7 (xs : List Entry) :
    review check_d78dbc6c625a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d78dbc6c625a_7 x :=
  witness _ _
example : tests check_d78dbc6c625a_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十七条（节选）　任何单位和个人不得擅自更改文物保护单位的名称和级别。
普遍禁止
-/
def check_0620c51a80d2_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自更改文物保护单位的名称和级别", true⟩
theorem rule_0620c51a80d2_17 (xs : List Entry) :
    review check_0620c51a80d2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0620c51a80d2_17 x :=
  witness _ _
example : tests check_0620c51a80d2_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第十五条（节选）　任何单位和个人不得干扰、拒绝执行或任意改变水量分配、调度计划。
普遍禁止
-/
def check_684860845023_15 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、拒绝执行或任意改变水量分配、调度计划", true⟩
theorem rule_684860845023_15 (xs : List Entry) :
    review check_684860845023_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_684860845023_15 x :=
  witness _ _
example : tests check_684860845023_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处应当确定相应人员负责法制宣传教育工作。
乡镇和街道职责
-/
def check_ad434c1bc0a2_19 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定相应人员负责法制宣传教育工作", false⟩
theorem rule_ad434c1bc0a2_19 (xs : List Entry) :
    review check_ad434c1bc0a2_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad434c1bc0a2_19 x :=
  witness _ _
example : tests check_ad434c1bc0a2_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五条（节选）　乡（镇）人民政府和街道办事处应当根据职责配合有关部门做好本辖区内的燃气管理工作。
乡镇和街道职责
-/
def check_96e9ff15fea7_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "根据职责配合有关部门做好本辖区内的燃气管理工作", false⟩
theorem rule_96e9ff15fea7_5 (xs : List Entry) :
    review check_96e9ff15fea7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96e9ff15fea7_5 x :=
  witness _ _
example : tests check_96e9ff15fea7_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十三条（节选）　乡（镇）人民政府和街道办事处应当落实专项经费，负责辖区内公共部位、公共绿地的病媒生物防治工作。
乡镇和街道职责
-/
def check_6189c2d16e07_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "落实专项经费，负责辖区内公共部位、公共绿地的病媒生物防治工作", false⟩
theorem rule_6189c2d16e07_13 (xs : List Entry) :
    review check_6189c2d16e07_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6189c2d16e07_13 x :=
  witness _ _
example : tests check_6189c2d16e07_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市甬江奉化江余姚江河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f2f67bd2508
原文节选
第十条（节选）　任何单位和个人不得擅自移动或损坏界桩和公告牌。
普遍禁止
-/
def check_786be5bc8a2a_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或损坏界桩和公告牌", true⟩
theorem rule_786be5bc8a2a_10 (xs : List Entry) :
    review check_786be5bc8a2a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_786be5bc8a2a_10 x :=
  witness _ _
example : tests check_786be5bc8a2a_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照各自职责开展终身教育工作。
乡镇和街道职责
-/
def check_c6d7483ef278_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自职责开展终身教育工作", false⟩
theorem rule_c6d7483ef278_6 (xs : List Entry) :
    review check_c6d7483ef278_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6d7483ef278_6 x :=
  witness _ _
example : tests check_c6d7483ef278_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第八条（节选）　村（居）民委员会应当运用多种形式普及节能知识，指导家庭节能，倡导节能环保的生活方式。
村居委员会职责
-/
def check_1787aa1f89ec_8 : Rule := ⟨.committees, "村（居）民委员会", "运用多种形式普及节能知识，指导家庭节能，倡导节能环保的生活方式", false⟩
theorem rule_1787aa1f89ec_8 (xs : List Entry) :
    review check_1787aa1f89ec_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1787aa1f89ec_8 x :=
  witness _ _
example : tests check_1787aa1f89ec_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第四十一条（节选）　各级人民政府及其有关部门应当依法处理并及时反馈。
各级职责
-/
def check_459dbc8a5f25_41 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "依法处理并及时反馈", false⟩
theorem rule_459dbc8a5f25_41 (xs : List Entry) :
    review check_459dbc8a5f25_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_459dbc8a5f25_41 x :=
  witness _ _
example : tests check_459dbc8a5f25_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当结合辖区内非物质文化遗产资源情况，将非物质文化遗产保护与美丽乡村、特色小镇、特色街区等建设相结合，并支持社区（村）利用基层综合性文化中心、农村文化礼堂等公共设施或者历史建筑开展非物质文化遗产的展示、体验、宣传、交流等活动。
乡镇和街道职责
-/
def check_518174251823_17 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合辖区内非物质文化遗产资源情况，将非物质文化遗产保护与美丽乡村、特色小镇、特色街区等建设相结合，并支持社区（村）利用基层综合性文化中心、农村文化礼堂等公共设施或者历史建筑开展非物质文化遗产的展示、体验、宣传、交流等活动", false⟩
theorem rule_518174251823_17 (xs : List Entry) :
    review check_518174251823_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_518174251823_17 x :=
  witness _ _
example : tests check_518174251823_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第十条（节选）　任何单位和个人不得擅自移动或者破坏保护区的界碑、标志物和保护设施。
普遍禁止
-/
def check_a390109c28f6_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏保护区的界碑、标志物和保护设施", true⟩
theorem rule_a390109c28f6_10 (xs : List Entry) :
    review check_a390109c28f6_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a390109c28f6_10 x :=
  witness _ _
example : tests check_a390109c28f6_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第九条（节选）　村（居）民委员会应当协助做好辖区内的家庭暴力预防、纠纷调解等工作,开展文明家庭创建活动,宣传家庭暴力预防和自我保护的知识,推动将预防和制止家庭暴力内容纳入村规民约和社区公约。
村居委员会职责
-/
def check_12ca3594e2e8_9 : Rule := ⟨.committees, "村（居）民委员会", "协助做好辖区内的家庭暴力预防、纠纷调解等工作,开展文明家庭创建活动,宣传家庭暴力预防和自我保护的知识,推动将预防和制止家庭暴力内容纳入村规民约和社区公约", false⟩
theorem rule_12ca3594e2e8_9 (xs : List Entry) :
    review check_12ca3594e2e8_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12ca3594e2e8_9 x :=
  witness _ _
example : tests check_12ca3594e2e8_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

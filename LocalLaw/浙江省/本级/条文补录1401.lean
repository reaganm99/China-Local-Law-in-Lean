import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第二十三条（节选）　受委托单位应当遵守相关质量管理规范，
标准规范核对
-/
def check_baf7d672ccde_23 : Rule := ⟨.technical, "受委托单位", "遵守", "相关质量管理规范", []⟩
theorem rule_baf7d672ccde_23 (e : Evidence) :
    review check_baf7d672ccde_23 e = .unmet ↔ gap check_baf7d672ccde_23 e :=
  gap_iff check_baf7d672ccde_23 e
example : tests check_baf7d672ccde_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第六条（节选）　从业单位、从业人员应当遵守法律、法规和规章规定，
规定要求核对
-/
def check_a0174035763a_6 : Rule := ⟨.provisions, "从业单位、从业人员", "遵守", "法律、法规和规章规定", []⟩
theorem rule_a0174035763a_6 (e : Evidence) :
    review check_a0174035763a_6 e = .unmet ↔ gap check_a0174035763a_6 e :=
  gap_iff check_a0174035763a_6 e
example : tests check_a0174035763a_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第五十八条（节选）　中介服务机构收费应当符合国家和省价格管理有关规定。
规定要求核对
-/
def check_11feac31dc92_58 : Rule := ⟨.provisions, "中介服务机构收费", "符合", "国家和省价格管理有关规定", []⟩
theorem rule_11feac31dc92_58 (e : Evidence) :
    review check_11feac31dc92_58 e = .unmet ↔ gap check_11feac31dc92_58 e :=
  gap_iff check_11feac31dc92_58 e
example : tests check_11feac31dc92_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十一条（节选）　新建、扩建、改建水泥生产项目、预拌混凝土和预拌砂浆生产项目以及散装水泥中转配送站，应当符合国土空间规划以及散装水泥、预拌混凝土和预拌砂浆发展规划，
规划方案核对
-/
def check_dfafabc849dc_11 : Rule := ⟨.planning, "新建、扩建、改建水泥生产项目、预拌混凝土和预拌砂浆生产项目以及散装水泥中转配送站，", "符合", "国土空间规划以及散装水泥、预拌混凝土和预拌砂浆发展规划", []⟩
theorem rule_dfafabc849dc_11 (e : Evidence) :
    review check_dfafabc849dc_11 e = .unmet ↔ gap check_dfafabc849dc_11 e :=
  gap_iff check_dfafabc849dc_11 e
example : tests check_dfafabc849dc_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第十六条（节选）　散装水泥、预拌混凝土和预拌砂浆的生产、运输、储存和使用应当符合安全生产和环境保护的要求。
规定要求核对
-/
def check_dfafabc849dc_16 : Rule := ⟨.provisions, "散装水泥、预拌混凝土和预拌砂浆的生产、运输、储存和使用", "符合", "安全生产和环境保护的要求", []⟩
theorem rule_dfafabc849dc_16 (e : Evidence) :
    review check_dfafabc849dc_16 e = .unmet ↔ gap check_dfafabc849dc_16 e :=
  gap_iff check_dfafabc849dc_16 e
example : tests check_dfafabc849dc_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8a9f8281cd7
原文节选
第二十二条（节选）　现场搅拌混凝土、砂浆的施工单位，应当遵守环境保护和城市市容环境卫生管理的规定，
规定要求核对
-/
def check_dfafabc849dc_22 : Rule := ⟨.provisions, "现场搅拌混凝土、砂浆的施工单位，", "遵守", "环境保护和城市市容环境卫生管理的规定", []⟩
theorem rule_dfafabc849dc_22 (e : Evidence) :
    review check_dfafabc849dc_22 e = .unmet ↔ gap check_dfafabc849dc_22 e :=
  gap_iff check_dfafabc849dc_22 e
example : tests check_dfafabc849dc_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第十九条（节选）　嘉善县国土空间详细规划、国土空间相关专项规划应当符合示范区国土空间总体规划。
规划方案核对
-/
def check_e6b96dfa6709_19 : Rule := ⟨.planning, "嘉善县国土空间详细规划、国土空间相关专项规划", "符合", "示范区国土空间总体规划", []⟩
theorem rule_e6b96dfa6709_19 (e : Evidence) :
    review check_e6b96dfa6709_19 e = .unmet ↔ gap check_e6b96dfa6709_19 e :=
  gap_iff check_e6b96dfa6709_19 e
example : tests check_e6b96dfa6709_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第十五条（节选）　公共管理和服务机构收集数据应当遵循合法、正当、必要的原则，
并列原则核对
-/
def check_45e0a4ea979f_15 : Rule := ⟨.principles, "公共管理和服务机构收集数据", "遵循", "合法", ["正当", "必要"]⟩
theorem rule_45e0a4ea979f_15 (e : Evidence) :
    review check_45e0a4ea979f_15 e = .unmet ↔ gap check_45e0a4ea979f_15 e :=
  gap_iff check_45e0a4ea979f_15 e
example : tests check_45e0a4ea979f_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第二十七条（节选）　公共数据开放应当遵循依法、规范、公平、优质、便民的原则。
并列原则核对
-/
def check_45e0a4ea979f_27 : Rule := ⟨.principles, "公共数据开放", "遵循", "依法", ["规范", "公平", "优质", "便民"]⟩
theorem rule_45e0a4ea979f_27 (e : Evidence) :
    review check_45e0a4ea979f_27 e = .unmet ↔ gap check_45e0a4ea979f_27 e :=
  gap_iff check_45e0a4ea979f_27 e
example : tests check_45e0a4ea979f_27 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第五条（节选）　辅警管理应当遵循依法规范、权责明晰、合理保障、严格监督的原则。
并列原则核对
-/
def check_27ae4f0e088d_5 : Rule := ⟨.principles, "辅警管理", "遵循", "依法规范", ["权责明晰", "合理保障", "严格监督"]⟩
theorem rule_27ae4f0e088d_5 (e : Evidence) :
    review check_27ae4f0e088d_5 e = .unmet ↔ gap check_27ae4f0e088d_5 e :=
  gap_iff check_27ae4f0e088d_5 e
example : tests check_27ae4f0e088d_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第三条（节选）　公益林和森林公园的管理，应当遵循科学划定、严格保护、适度利用、合理补偿的原则。
并列原则核对
-/
def check_2aee70f4b30d_3 : Rule := ⟨.principles, "公益林和森林公园的管理，", "遵循", "科学划定", ["严格保护", "适度利用", "合理补偿"]⟩
theorem rule_2aee70f4b30d_3 (e : Evidence) :
    review check_2aee70f4b30d_3 e = .unmet ↔ gap check_2aee70f4b30d_3 e :=
  gap_iff check_2aee70f4b30d_3 e
example : tests check_2aee70f4b30d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省公益林和森林公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f13c2709a9
原文节选
第二十二条（节选）　在森林公园内从事旅游、休闲等经营活动，应当符合森林公园总体规划，
规划方案核对
-/
def check_2aee70f4b30d_22 : Rule := ⟨.planning, "在森林公园内从事旅游、休闲等经营活动，", "符合", "森林公园总体规划", []⟩
theorem rule_2aee70f4b30d_22 (e : Evidence) :
    review check_2aee70f4b30d_22 e = .unmet ↔ gap check_2aee70f4b30d_22 e :=
  gap_iff check_2aee70f4b30d_22 e
example : tests check_2aee70f4b30d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十一条（节选）　公路建设应当符合公路发展规划要求和公路工程技术标准，
标准规范核对
-/
def check_d18ec3078464_11 : Rule := ⟨.technical, "公路建设", "符合", "公路发展规划要求和公路工程技术标准", []⟩
theorem rule_d18ec3078464_11 (e : Evidence) :
    review check_d18ec3078464_11 e = .unmet ↔ gap check_d18ec3078464_11 e :=
  gap_iff check_d18ec3078464_11 e
example : tests check_d18ec3078464_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第十五条（节选）　公路附属设施应当符合相关技术标准，
标准规范核对
-/
def check_d18ec3078464_15 : Rule := ⟨.technical, "公路附属设施", "符合", "相关技术标准", []⟩
theorem rule_d18ec3078464_15 (e : Evidence) :
    review check_d18ec3078464_15 e = .unmet ↔ gap check_d18ec3078464_15 e :=
  gap_iff check_d18ec3078464_15 e
example : tests check_d18ec3078464_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第三条（节选）　捐赠和受赠行为应当符合法律、法规和社会公德的要求，
规定要求核对
-/
def check_2e8ccd247d08_3 : Rule := ⟨.provisions, "捐赠和受赠行为", "符合", "法律、法规和社会公德的要求", []⟩
theorem rule_2e8ccd247d08_3 (e : Evidence) :
    review check_2e8ccd247d08_3 e = .unmet ↔ gap check_2e8ccd247d08_3 e :=
  gap_iff check_2e8ccd247d08_3 e
example : tests check_2e8ccd247d08_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e92c05506e7
原文节选
第十六条（节选）　捐赠建设工程项目的确定和选址，应当符合国土空间规划，
规划方案核对
-/
def check_2e8ccd247d08_16 : Rule := ⟨.planning, "捐赠建设工程项目的确定和选址，", "符合", "国土空间规划", []⟩
theorem rule_2e8ccd247d08_16 (e : Evidence) :
    review check_2e8ccd247d08_16 e = .unmet ↔ gap check_2e8ccd247d08_16 e :=
  gap_iff check_2e8ccd247d08_16 e
example : tests check_2e8ccd247d08_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十一条（节选）　社会调查机构、评估机构等中介机构接受委托提供调查服务的，应当遵守相关法律、法规、标准、技术规范等规定，
规定要求核对
-/
def check_72fef06329bb_21 : Rule := ⟨.provisions, "社会调查机构、评估机构等中介机构接受委托提供调查服务的，", "遵守", "相关法律、法规、标准、技术规范等规定", []⟩
theorem rule_72fef06329bb_21 (e : Evidence) :
    review check_72fef06329bb_21 e = .unmet ↔ gap check_72fef06329bb_21 e :=
  gap_iff check_72fef06329bb_21 e
example : tests check_72fef06329bb_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第三十二条（节选）　县级以上人民政府及有关部门制定政策、开发利用资源、布局建设项目和审批、核准固定资产投资项目，应当符合规划要求。
规划方案核对
-/
def check_df5b44209454_32 : Rule := ⟨.planning, "县级以上人民政府及有关部门制定政策、开发利用资源、布局建设项目和审批、核准固定资产投资项目，", "符合", "规划要求", []⟩
theorem rule_df5b44209454_32 (e : Evidence) :
    review check_df5b44209454_32 e = .unmet ↔ gap check_df5b44209454_32 e :=
  gap_iff check_df5b44209454_32 e
example : tests check_df5b44209454_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第六条（节选）　司法鉴定活动应当遵循客观、公正、科学的原则，
并列原则核对
-/
def check_e4ea9ff0f7c0_6 : Rule := ⟨.principles, "司法鉴定活动", "遵循", "客观", ["公正", "科学"]⟩
theorem rule_e4ea9ff0f7c0_6 (e : Evidence) :
    review check_e4ea9ff0f7c0_6 e = .unmet ↔ gap check_e4ea9ff0f7c0_6 e :=
  gap_iff check_e4ea9ff0f7c0_6 e
example : tests check_e4ea9ff0f7c0_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第五十六条（节选）　建设工程设计方案应当符合规划条件、规划要求、相关技术标准和规范。
规定要求核对
-/
def check_60cad60d0f0b_56 : Rule := ⟨.provisions, "建设工程设计方案", "符合", "规划条件、规划要求、相关技术标准和规范", []⟩
theorem rule_60cad60d0f0b_56 (e : Evidence) :
    review check_60cad60d0f0b_56 e = .unmet ↔ gap check_60cad60d0f0b_56 e :=
  gap_iff check_60cad60d0f0b_56 e
example : tests check_60cad60d0f0b_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三条（节选）　房屋征收与补偿应当遵循决策民主、程序正当、补偿公平、结果公开的原则。
并列原则核对
-/
def check_384a6841e707_3 : Rule := ⟨.principles, "房屋征收与补偿", "遵循", "决策民主", ["程序正当", "补偿公平", "结果公开"]⟩
theorem rule_384a6841e707_3 (e : Evidence) :
    review check_384a6841e707_3 e = .unmet ↔ gap check_384a6841e707_3 e :=
  gap_iff check_384a6841e707_3 e
example : tests check_384a6841e707_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第三条（节选）　土地整治应当坚持生态环境保护优先、质量第一和科学合理开发利用的原则，
并列原则核对
-/
def check_0c33a0f57465_3 : Rule := ⟨.principles, "土地整治", "坚持", "生态环境保护优先", ["质量第一和科学合理开发利用"]⟩
theorem rule_0c33a0f57465_3 (e : Evidence) :
    review check_0c33a0f57465_3 e = .unmet ↔ gap check_0c33a0f57465_3 e :=
  gap_iff check_0c33a0f57465_3 e
example : tests check_0c33a0f57465_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第三十九条（节选）　已建的建筑物（构筑物），需要重建、改建、扩建的，应当符合国土空间规划的要求，
规划方案核对
-/
def check_e17812b3f9ad_39 : Rule := ⟨.planning, "已建的建筑物（构筑物），需要重建、改建、扩建的，", "符合", "国土空间规划的要求", []⟩
theorem rule_e17812b3f9ad_39 (e : Evidence) :
    review check_e17812b3f9ad_39 e = .unmet ↔ gap check_e17812b3f9ad_39 e :=
  gap_iff check_e17812b3f9ad_39 e
example : tests check_e17812b3f9ad_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十四条（节选）　农村村民建造住宅应当符合国土空间规划和用途管制要求，
规定要求核对
-/
def check_e17812b3f9ad_54 : Rule := ⟨.provisions, "农村村民建造住宅", "符合", "国土空间规划和用途管制要求", []⟩
theorem rule_e17812b3f9ad_54 (e : Evidence) :
    review check_e17812b3f9ad_54 e = .unmet ↔ gap check_e17812b3f9ad_54 e :=
  gap_iff check_e17812b3f9ad_54 e
example : tests check_e17812b3f9ad_54 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三条（节选）　地方金融工作应当遵循分类管理、稳妥审慎、防控风险、创新发展的原则。
并列原则核对
-/
def check_2aa226d2ee0f_3 : Rule := ⟨.principles, "地方金融工作", "遵循", "分类管理", ["稳妥审慎", "防控风险", "创新发展"]⟩
theorem rule_2aa226d2ee0f_3 (e : Evidence) :
    review check_2aa226d2ee0f_3 e = .unmet ↔ gap check_2aa226d2ee0f_3 e :=
  gap_iff check_2aa226d2ee0f_3 e
example : tests check_2aa226d2ee0f_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第八条（节选）　地方金融组织开展金融活动，应当遵守合法经营、诚实守信、控制风险的原则，
并列原则核对
-/
def check_2aa226d2ee0f_8 : Rule := ⟨.principles, "地方金融组织开展金融活动，", "遵守", "合法经营", ["诚实守信", "控制风险"]⟩
theorem rule_2aa226d2ee0f_8 (e : Evidence) :
    review check_2aa226d2ee0f_8 e = .unmet ↔ gap check_2aa226d2ee0f_8 e :=
  gap_iff check_2aa226d2ee0f_8 e
example : tests check_2aa226d2ee0f_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第九条（节选）　城市中的建筑物、构筑物和其他设施应当符合城市容貌标准。
标准规范核对
-/
def check_6d2c6d399ac6_9 : Rule := ⟨.technical, "城市中的建筑物、构筑物和其他设施", "符合", "城市容貌标准", []⟩
theorem rule_6d2c6d399ac6_9 (e : Evidence) :
    review check_6d2c6d399ac6_9 e = .unmet ↔ gap check_6d2c6d399ac6_9 e :=
  gap_iff check_6d2c6d399ac6_9 e
example : tests check_6d2c6d399ac6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第二十五条（节选）　环境卫生责任区的环境卫生应当符合国家和省城市环境卫生质量标准，
标准规范核对
-/
def check_6d2c6d399ac6_25 : Rule := ⟨.technical, "环境卫生责任区的环境卫生", "符合", "国家和省城市环境卫生质量标准", []⟩
theorem rule_6d2c6d399ac6_25 (e : Evidence) :
    review check_6d2c6d399ac6_25 e = .unmet ↔ gap check_6d2c6d399ac6_25 e :=
  gap_iff check_6d2c6d399ac6_25 e
example : tests check_6d2c6d399ac6_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十条（节选）　新建、扩建燃煤（燃油）锅炉、窑炉应当符合国家和省有关规定。
规定要求核对
-/
def check_54f0da2e9810_30 : Rule := ⟨.provisions, "新建、扩建燃煤（燃油）锅炉、窑炉", "符合", "国家和省有关规定", []⟩
theorem rule_54f0da2e9810_30 (e : Evidence) :
    review check_54f0da2e9810_30 e = .unmet ↔ gap check_54f0da2e9810_30 e :=
  gap_iff check_54f0da2e9810_30 e
example : tests check_54f0da2e9810_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第三十六条（节选）　在本省申请注册登记的机动车和省外转入登记的机动车，应当符合本省执行的机动车大气污染物排放标准。
标准规范核对
-/
def check_54f0da2e9810_36 : Rule := ⟨.technical, "在本省申请注册登记的机动车和省外转入登记的机动车，", "符合", "本省执行的机动车大气污染物排放标准", []⟩
theorem rule_54f0da2e9810_36 (e : Evidence) :
    review check_54f0da2e9810_36 e = .unmet ↔ gap check_54f0da2e9810_36 e :=
  gap_iff check_54f0da2e9810_36 e
example : tests check_54f0da2e9810_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第八条（节选）　涉及大运河水体、岸线和环境的各类区域规划、专项规划，应当符合大运河遗产保护规划。
规划方案核对
-/
def check_eba578d8fae2_8 : Rule := ⟨.planning, "涉及大运河水体、岸线和环境的各类区域规划、专项规划，", "符合", "大运河遗产保护规划", []⟩
theorem rule_eba578d8fae2_8 (e : Evidence) :
    review check_eba578d8fae2_8 e = .unmet ↔ gap check_eba578d8fae2_8 e :=
  gap_iff check_eba578d8fae2_8 e
example : tests check_eba578d8fae2_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第十四条（节选）　遗产区和缓冲区内的河道清淤疏浚、设施维护、居民住宅维修和树木种植等活动，应当符合大运河遗产保护规划的要求，
规划方案核对
-/
def check_eba578d8fae2_14 : Rule := ⟨.planning, "遗产区和缓冲区内的河道清淤疏浚、设施维护、居民住宅维修和树木种植等活动，", "符合", "大运河遗产保护规划的要求", []⟩
theorem rule_eba578d8fae2_14 (e : Evidence) :
    review check_eba578d8fae2_14 e = .unmet ↔ gap check_eba578d8fae2_14 e :=
  gap_iff check_eba578d8fae2_14 e
example : tests check_eba578d8fae2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第二十六条（节选）　大运河文化带、大运河国家文化公园建设，以及发展大运河航运、水利功能，应当符合国家和省保护规划相关要求，
规定要求核对
-/
def check_eba578d8fae2_26 : Rule := ⟨.provisions, "大运河文化带、大运河国家文化公园建设，以及发展大运河航运、水利功能，", "符合", "国家和省保护规划相关要求", []⟩
theorem rule_eba578d8fae2_26 (e : Evidence) :
    review check_eba578d8fae2_26 e = .unmet ↔ gap check_eba578d8fae2_26 e :=
  gap_iff check_eba578d8fae2_26 e
example : tests check_eba578d8fae2_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十条（节选）　配套建设幼儿园，应当遵守国家和省有关居民住宅区配套幼儿园建设管理的规定，
规定要求核对
-/
def check_0c1cdcfae74b_10 : Rule := ⟨.provisions, "配套建设幼儿园，", "遵守", "国家和省有关居民住宅区配套幼儿园建设管理的规定", []⟩
theorem rule_0c1cdcfae74b_10 (e : Evidence) :
    review check_0c1cdcfae74b_10 e = .unmet ↔ gap check_0c1cdcfae74b_10 e :=
  gap_iff check_0c1cdcfae74b_10 e
example : tests check_0c1cdcfae74b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十二条（节选）　幼儿园建设和装修应当执行国家和省有关规定，
规定要求核对
-/
def check_0c1cdcfae74b_12 : Rule := ⟨.provisions, "幼儿园建设和装修", "执行", "国家和省有关规定", []⟩
theorem rule_0c1cdcfae74b_12 (e : Evidence) :
    review check_0c1cdcfae74b_12 e = .unmet ↔ gap check_0c1cdcfae74b_12 e :=
  gap_iff check_0c1cdcfae74b_12 e
example : tests check_0c1cdcfae74b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第三十条（节选）　幼儿园实施保育和教育，应当执行国家和省有关规定，
规定要求核对
-/
def check_0c1cdcfae74b_30 : Rule := ⟨.provisions, "幼儿园实施保育和教育，", "执行", "国家和省有关规定", []⟩
theorem rule_0c1cdcfae74b_30 (e : Evidence) :
    review check_0c1cdcfae74b_30 e = .unmet ↔ gap check_0c1cdcfae74b_30 e :=
  gap_iff check_0c1cdcfae74b_30 e
example : tests check_0c1cdcfae74b_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十四条（节选）　化工园区的设立应当符合国土空间规划和化工产业发展规划的相关要求，
规定要求核对
-/
def check_b5167ffa0dff_34 : Rule := ⟨.provisions, "化工园区的设立", "符合", "国土空间规划和化工产业发展规划的相关要求", []⟩
theorem rule_b5167ffa0dff_34 (e : Evidence) :
    review check_b5167ffa0dff_34 e = .unmet ↔ gap check_b5167ffa0dff_34 e :=
  gap_iff check_b5167ffa0dff_34 e
example : tests check_b5167ffa0dff_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第二十九条（节选）　职业俱乐部开展各项体育活动，应当遵守有关法律、法规、规章和协会章程的规定。
规定要求核对
-/
def check_f0cabe18ee21_29 : Rule := ⟨.provisions, "职业俱乐部开展各项体育活动，", "遵守", "有关法律、法规、规章和协会章程的规定", []⟩
theorem rule_f0cabe18ee21_29 (e : Evidence) :
    review check_f0cabe18ee21_29 e = .unmet ↔ gap check_f0cabe18ee21_29 e :=
  gap_iff check_f0cabe18ee21_29 e
example : tests check_f0cabe18ee21_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十四条（节选）　公安机关对电信网络诈骗涉案资金适用冻结措施，应当遵守有关资金冻结的法律、行政法规和国家规定，
规定要求核对
-/
def check_45d0e196758b_24 : Rule := ⟨.provisions, "公安机关对电信网络诈骗涉案资金适用冻结措施，", "遵守", "有关资金冻结的法律、行政法规和国家规定", []⟩
theorem rule_45d0e196758b_24 (e : Evidence) :
    review check_45d0e196758b_24 e = .unmet ↔ gap check_45d0e196758b_24 e :=
  gap_iff check_45d0e196758b_24 e
example : tests check_45d0e196758b_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十五条（节选）　归侨、侨眷要求自建住房，应当符合村庄和集镇规划，
规划方案核对
-/
def check_964c4b0f9b44_15 : Rule := ⟨.planning, "归侨、侨眷要求自建住房，", "符合", "村庄和集镇规划", []⟩
theorem rule_964c4b0f9b44_15 (e : Evidence) :
    review check_964c4b0f9b44_15 e = .unmet ↔ gap check_964c4b0f9b44_15 e :=
  gap_iff check_964c4b0f9b44_15 e
example : tests check_964c4b0f9b44_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第七条（节选）　矿山设计必须符合矿山安全规程和行业技术规范。
标准规范核对
-/
def check_faaa796157c7_7 : Rule := ⟨.technical, "矿山设计", "符合", "矿山安全规程和行业技术规范", []⟩
theorem rule_faaa796157c7_7 (e : Evidence) :
    review check_faaa796157c7_7 e = .unmet ↔ gap check_faaa796157c7_7 e :=
  gap_iff check_faaa796157c7_7 e
example : tests check_faaa796157c7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第三十一条（节选）　公共机构应当遵守国家和省有关公共机构节能规定，
规定要求核对
-/
def check_c8c53797ea94_31 : Rule := ⟨.provisions, "公共机构", "遵守", "国家和省有关公共机构节能规定", []⟩
theorem rule_c8c53797ea94_31 (e : Evidence) :
    review check_c8c53797ea94_31 e = .unmet ↔ gap check_c8c53797ea94_31 e :=
  gap_iff check_c8c53797ea94_31 e
example : tests check_c8c53797ea94_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第十四条（节选）　教练车应当符合国家安全技术标准，
标准规范核对
-/
def check_8466f6c8c5a3_14 : Rule := ⟨.technical, "教练车", "符合", "国家安全技术标准", []⟩
theorem rule_8466f6c8c5a3_14 (e : Evidence) :
    review check_8466f6c8c5a3_14 e = .unmet ↔ gap check_8466f6c8c5a3_14 e :=
  gap_iff check_8466f6c8c5a3_14 e
example : tests check_8466f6c8c5a3_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十三条（节选）　电动自行车、残疾人机动轮椅车应当符合国家和地方安全技术标准。
标准规范核对
-/
def check_8466f6c8c5a3_23 : Rule := ⟨.technical, "电动自行车、残疾人机动轮椅车", "符合", "国家和地方安全技术标准", []⟩
theorem rule_8466f6c8c5a3_23 (e : Evidence) :
    review check_8466f6c8c5a3_23 e = .unmet ↔ gap check_8466f6c8c5a3_23 e :=
  gap_iff check_8466f6c8c5a3_23 e
example : tests check_8466f6c8c5a3_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四十七条（节选）　审计机关收集和处理相关数据应当遵守网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求，
规定要求核对
-/
def check_0c47ceb99515_47 : Rule := ⟨.provisions, "审计机关收集和处理相关数据", "遵守", "网络安全、数据安全、个人信息保护等法律、法规以及国家标准的强制性要求", []⟩
theorem rule_0c47ceb99515_47 (e : Evidence) :
    review check_0c47ceb99515_47 e = .unmet ↔ gap check_0c47ceb99515_47 e :=
  gap_iff check_0c47ceb99515_47 e
example : tests check_0c47ceb99515_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第三条（节选）　工会劳动法律监督应当遵循依法监督、客观公正、与有关部门密切合作的原则。
并列原则核对
-/
def check_27b8b8410cb3_3 : Rule := ⟨.principles, "工会劳动法律监督", "遵循", "依法监督", ["客观公正", "与有关部门密切合作"]⟩
theorem rule_27b8b8410cb3_3 (e : Evidence) :
    review check_27b8b8410cb3_3 e = .unmet ↔ gap check_27b8b8410cb3_3 e :=
  gap_iff check_27b8b8410cb3_3 e
example : tests check_27b8b8410cb3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十四条（节选）　设置户外广告设施，应当符合户外广告设施的设置规划和技术规范。
标准规范核对
-/
def check_f88a3c505d39_24 : Rule := ⟨.technical, "设置户外广告设施，", "符合", "户外广告设施的设置规划和技术规范", []⟩
theorem rule_f88a3c505d39_24 (e : Evidence) :
    review check_f88a3c505d39_24 e = .unmet ↔ gap check_f88a3c505d39_24 e :=
  gap_iff check_f88a3c505d39_24 e
example : tests check_f88a3c505d39_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十四条（节选）　广播电视台（站）制作和播放节目，应当遵守《中华人民共和国著作权法》的有关规定，
规定要求核对
-/
def check_572cf33c114c_24 : Rule := ⟨.provisions, "广播电视台（站）制作和播放节目，", "遵守", "《中华人民共和国著作权法》的有关规定", []⟩
theorem rule_572cf33c114c_24 (e : Evidence) :
    review check_572cf33c114c_24 e = .unmet ↔ gap check_572cf33c114c_24 e :=
  gap_iff check_572cf33c114c_24 e
example : tests check_572cf33c114c_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十六条（节选）　广播电视台（站）播放广告应当遵守法律、法规和国家有关规定。
规定要求核对
-/
def check_572cf33c114c_26 : Rule := ⟨.provisions, "广播电视台（站）播放广告", "遵守", "法律、法规和国家有关规定", []⟩
theorem rule_572cf33c114c_26 (e : Evidence) :
    review check_572cf33c114c_26 e = .unmet ↔ gap check_572cf33c114c_26 e :=
  gap_iff check_572cf33c114c_26 e
example : tests check_572cf33c114c_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十二条（节选）　广播电视覆盖网使用的技术设备应当符合国家标准和行业标准。
标准规范核对
-/
def check_572cf33c114c_32 : Rule := ⟨.technical, "广播电视覆盖网使用的技术设备", "符合", "国家标准和行业标准", []⟩
theorem rule_572cf33c114c_32 (e : Evidence) :
    review check_572cf33c114c_32 e = .unmet ↔ gap check_572cf33c114c_32 e :=
  gap_iff check_572cf33c114c_32 e
example : tests check_572cf33c114c_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第三十三条（节选）　广播电视工程设计、施工、安装应当符合国家规定的技术标准和技术规范。
标准规范核对
-/
def check_572cf33c114c_33 : Rule := ⟨.technical, "广播电视工程设计、施工、安装", "符合", "国家规定的技术标准和技术规范", []⟩
theorem rule_572cf33c114c_33 (e : Evidence) :
    review check_572cf33c114c_33 e = .unmet ↔ gap check_572cf33c114c_33 e :=
  gap_iff check_572cf33c114c_33 e
example : tests check_572cf33c114c_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十三条（节选）　施工承包商购买、使用建筑材料、设备必须符合设计文件的要求和产品质量标准。
标准规范核对
-/
def check_f1f575bc8621_23 : Rule := ⟨.technical, "施工承包商购买、使用建筑材料、设备", "符合", "设计文件的要求和产品质量标准", []⟩
theorem rule_f1f575bc8621_23 (e : Evidence) :
    review check_f1f575bc8621_23 e = .unmet ↔ gap check_f1f575bc8621_23 e :=
  gap_iff check_f1f575bc8621_23 e
example : tests check_f1f575bc8621_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十七条（节选）　项目负责人应当遵守国家有关法律、法规、技术规程，
标准规范核对
-/
def check_f1f575bc8621_27 : Rule := ⟨.technical, "项目负责人", "遵守", "国家有关法律、法规、技术规程", []⟩
theorem rule_f1f575bc8621_27 (e : Evidence) :
    review check_f1f575bc8621_27 e = .unmet ↔ gap check_f1f575bc8621_27 e :=
  gap_iff check_f1f575bc8621_27 e
example : tests check_f1f575bc8621_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第八条（节选）　工程勘察设计单位聘用离退休工程勘察设计人员，应当遵守国家和省的有关规定。
规定要求核对
-/
def check_9a4dde59e5ff_8 : Rule := ⟨.provisions, "工程勘察设计单位聘用离退休工程勘察设计人员，", "遵守", "国家和省的有关规定", []⟩
theorem rule_9a4dde59e5ff_8 (e : Evidence) :
    review check_9a4dde59e5ff_8 e = .unmet ↔ gap check_9a4dde59e5ff_8 e :=
  gap_iff check_9a4dde59e5ff_8 e
example : tests check_9a4dde59e5ff_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十一条（节选）　工程设计应当符合工程安全规程和技术规范，
标准规范核对
-/
def check_9a4dde59e5ff_21 : Rule := ⟨.technical, "工程设计", "符合", "工程安全规程和技术规范", []⟩
theorem rule_9a4dde59e5ff_21 (e : Evidence) :
    review check_9a4dde59e5ff_21 e = .unmet ↔ gap check_9a4dde59e5ff_21 e :=
  gap_iff check_9a4dde59e5ff_21 e
example : tests check_9a4dde59e5ff_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十二条（节选）　工程设计文件中确定的工程造价、工期应当符合工程建设的标准、规范、规程，
标准规范核对
-/
def check_9a4dde59e5ff_22 : Rule := ⟨.technical, "工程设计文件中确定的工程造价、工期", "符合", "工程建设的标准、规范、规程", []⟩
theorem rule_9a4dde59e5ff_22 (e : Evidence) :
    review check_9a4dde59e5ff_22 e = .unmet ↔ gap check_9a4dde59e5ff_22 e :=
  gap_iff check_9a4dde59e5ff_22 e
example : tests check_9a4dde59e5ff_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第五条（节选）　监理单位从事监理业务，应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_7de2d199d388_5 : Rule := ⟨.principles, "监理单位从事监理业务，", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_7de2d199d388_5 (e : Evidence) :
    review check_7de2d199d388_5 e = .unmet ↔ gap check_7de2d199d388_5 e :=
  gap_iff check_7de2d199d388_5 e
example : tests check_7de2d199d388_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第二十条（节选）　施工承包商采购的建筑材料、设备、构配件，必须符合设计文件要求和产品质量标准。
标准规范核对
-/
def check_8ef5f872e704_20 : Rule := ⟨.technical, "施工承包商采购的建筑材料、设备、构配件，", "符合", "设计文件要求和产品质量标准", []⟩
theorem rule_8ef5f872e704_20 (e : Evidence) :
    review check_8ef5f872e704_20 e = .unmet ↔ gap check_8ef5f872e704_20 e :=
  gap_iff check_8ef5f872e704_20 e
example : tests check_8ef5f872e704_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第四十六条（节选）　属于不可移动文物的宗教活动场所应当遵守文物保护法律法规规定，
规定要求核对
-/
def check_50e39c7537f2_46 : Rule := ⟨.provisions, "属于不可移动文物的宗教活动场所", "遵守", "文物保护法律法规规定", []⟩
theorem rule_50e39c7537f2_46 (e : Evidence) :
    review check_50e39c7537f2_46 e = .unmet ↔ gap check_50e39c7537f2_46 e :=
  gap_iff check_50e39c7537f2_46 e
example : tests check_50e39c7537f2_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第八条（节选）　在本省申请注册登记和转入登记的机动车应当符合国家、省规定的机动车污染物排放标准。
标准规范核对
-/
def check_77ad534b25e0_8 : Rule := ⟨.technical, "在本省申请注册登记和转入登记的机动车", "符合", "国家、省规定的机动车污染物排放标准", []⟩
theorem rule_77ad534b25e0_8 (e : Evidence) :
    review check_77ad534b25e0_8 e = .unmet ↔ gap check_77ad534b25e0_8 e :=
  gap_iff check_77ad534b25e0_8 e
example : tests check_77ad534b25e0_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第五条（节选）　村经济合作社应当遵守宪法、法律、法规、规章和章程，
规定要求核对
-/
def check_edb23f184acc_5 : Rule := ⟨.provisions, "村经济合作社", "遵守", "宪法、法律、法规、规章和章程", []⟩
theorem rule_edb23f184acc_5 (e : Evidence) :
    review check_edb23f184acc_5 e = .unmet ↔ gap check_edb23f184acc_5 e :=
  gap_iff check_edb23f184acc_5 e
example : tests check_edb23f184acc_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十条（节选）　制定团体标准应当遵循开放、透明、公平的原则，
并列原则核对
-/
def check_93dc882ded32_20 : Rule := ⟨.principles, "制定团体标准", "遵循", "开放", ["透明", "公平"]⟩
theorem rule_93dc882ded32_20 (e : Evidence) :
    review check_93dc882ded32_20 e = .unmet ↔ gap check_93dc882ded32_20 e :=
  gap_iff check_93dc882ded32_20 e
example : tests check_93dc882ded32_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四条（节选）　从事检验服务活动，应当遵循独立、客观、公正、诚信的原则。
并列原则核对
-/
def check_07db8d648960_4 : Rule := ⟨.principles, "从事检验服务活动，", "遵循", "独立", ["客观", "公正", "诚信"]⟩
theorem rule_07db8d648960_4 (e : Evidence) :
    review check_07db8d648960_4 e = .unmet ↔ gap check_07db8d648960_4 e :=
  gap_iff check_07db8d648960_4 e
example : tests check_07db8d648960_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十七条（节选）　监督检验的抽样技术方法应当符合国家有关标准和技术规范，
标准规范核对
-/
def check_07db8d648960_37 : Rule := ⟨.technical, "监督检验的抽样技术方法", "符合", "国家有关标准和技术规范", []⟩
theorem rule_07db8d648960_37 (e : Evidence) :
    review check_07db8d648960_37 e = .unmet ↔ gap check_07db8d648960_37 e :=
  gap_iff check_07db8d648960_37 e
example : tests check_07db8d648960_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十三条（节选）　建（构）筑物安装的户外广告、太阳能热水器、信息接收装置等设施，应当符合安装技术规范，
标准规范核对
-/
def check_7934e130489a_23 : Rule := ⟨.technical, "建（构）筑物安装的户外广告、太阳能热水器、信息接收装置等设施，", "符合", "安装技术规范", []⟩
theorem rule_7934e130489a_23 (e : Evidence) :
    review check_7934e130489a_23 e = .unmet ↔ gap check_7934e130489a_23 e :=
  gap_iff check_7934e130489a_23 e
example : tests check_7934e130489a_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十六条（节选）　气候资源开发利用应当遵循规模开发、综合利用的原则，
并列原则核对
-/
def check_7934e130489a_36 : Rule := ⟨.principles, "气候资源开发利用", "遵循", "规模开发", ["综合利用"]⟩
theorem rule_7934e130489a_36 (e : Evidence) :
    review check_7934e130489a_36 e = .unmet ↔ gap check_7934e130489a_36 e :=
  gap_iff check_7934e130489a_36 e
example : tests check_7934e130489a_36 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第九条（节选）　水利工程建设项目应当符合流域综合规划，
规划方案核对
-/
def check_5235ea733c1f_9 : Rule := ⟨.planning, "水利工程建设项目", "符合", "流域综合规划", []⟩
theorem rule_5235ea733c1f_9 (e : Evidence) :
    review check_5235ea733c1f_9 e = .unmet ↔ gap check_5235ea733c1f_9 e :=
  gap_iff check_5235ea733c1f_9 e
example : tests check_5235ea733c1f_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第二十八条（节选）　新建、扩建、改建有水污染物排放的项目，必须遵守国家有关建设项目生态环境保护管理的规定。
规定要求核对
-/
def check_f995474ca4e9_28 : Rule := ⟨.provisions, "新建、扩建、改建有水污染物排放的项目，", "遵守", "国家有关建设项目生态环境保护管理的规定", []⟩
theorem rule_f995474ca4e9_28 (e : Evidence) :
    review check_f995474ca4e9_28 e = .unmet ↔ gap check_f995474ca4e9_28 e :=
  gap_iff check_f995474ca4e9_28 e
example : tests check_f995474ca4e9_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第三条（节选）　开发、利用、节约、保护水资源应当坚持节水优先、空间均衡、系统治理、两手发力的原则，
并列原则核对
-/
def check_9a4be0f5e2d3_3 : Rule := ⟨.principles, "开发、利用、节约、保护水资源", "坚持", "节水优先", ["空间均衡", "系统治理", "两手发力"]⟩
theorem rule_9a4be0f5e2d3_3 (e : Evidence) :
    review check_9a4be0f5e2d3_3 e = .unmet ↔ gap check_9a4be0f5e2d3_3 e :=
  gap_iff check_9a4be0f5e2d3_3 e
example : tests check_9a4be0f5e2d3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十二条（节选）　开发利用水资源应当符合水资源总体规划要求，
规划方案核对
-/
def check_9a4be0f5e2d3_12 : Rule := ⟨.planning, "开发利用水资源", "符合", "水资源总体规划要求", []⟩
theorem rule_9a4be0f5e2d3_12 (e : Evidence) :
    review check_9a4be0f5e2d3_12 e = .unmet ↔ gap check_9a4be0f5e2d3_12 e :=
  gap_iff check_9a4be0f5e2d3_12 e
example : tests check_9a4be0f5e2d3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第八条（节选）　编制海洋功能区划应当符合国家有关海洋功能区划编制的技术规范，
标准规范核对
-/
def check_9f30a973ea2c_8 : Rule := ⟨.technical, "编制海洋功能区划", "符合", "国家有关海洋功能区划编制的技术规范", []⟩
theorem rule_9f30a973ea2c_8 (e : Evidence) :
    review check_9f30a973ea2c_8 e = .unmet ↔ gap check_9f30a973ea2c_8 e :=
  gap_iff check_9f30a973ea2c_8 e
example : tests check_9f30a973ea2c_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第三条（节选）　海塘建设、维护和监督管理，应当坚持安全第一、生态保护、功能融合、惠民共享的原则，
并列原则核对
-/
def check_6ee22d207577_3 : Rule := ⟨.principles, "海塘建设、维护和监督管理，", "坚持", "安全第一", ["生态保护", "功能融合", "惠民共享"]⟩
theorem rule_6ee22d207577_3 (e : Evidence) :
    review check_6ee22d207577_3 e = .unmet ↔ gap check_6ee22d207577_3 e :=
  gap_iff check_6ee22d207577_3 e
example : tests check_6ee22d207577_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三条（节选）　发展海洋经济应当遵循陆海统筹、创新引领、开放合作、绿色发展的原则，
并列原则核对
-/
def check_b83d6c81f783_3 : Rule := ⟨.principles, "发展海洋经济", "遵循", "陆海统筹", ["创新引领", "开放合作", "绿色发展"]⟩
theorem rule_b83d6c81f783_3 (e : Evidence) :
    review check_b83d6c81f783_3 e = .unmet ↔ gap check_b83d6c81f783_3 e :=
  gap_iff check_b83d6c81f783_3 e
example : tests check_b83d6c81f783_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十九条（节选）　用于居住的出租房屋，应当符合消防安全要求；
规定要求核对
-/
def check_3c86310b273e_29 : Rule := ⟨.provisions, "用于居住的出租房屋，", "符合", "消防安全要求", []⟩
theorem rule_3c86310b273e_29 (e : Evidence) :
    review check_3c86310b273e_29 e = .unmet ↔ gap check_3c86310b273e_29 e :=
  gap_iff check_3c86310b273e_29 e
example : tests check_3c86310b273e_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第四十六条（节选）　专职消防队的组建、管理、使用和保障，应当符合国家和省有关规定。
规定要求核对
-/
def check_3c86310b273e_46 : Rule := ⟨.provisions, "专职消防队的组建、管理、使用和保障，", "符合", "国家和省有关规定", []⟩
theorem rule_3c86310b273e_46 (e : Evidence) :
    review check_3c86310b273e_46 e = .unmet ↔ gap check_3c86310b273e_46 e :=
  gap_iff check_3c86310b273e_46 e
example : tests check_3c86310b273e_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十一条（节选）　水产养殖用水和养殖水体的水质，应当符合渔业水质标准。
标准规范核对
-/
def check_1ff1733f35b3_31 : Rule := ⟨.technical, "水产养殖用水和养殖水体的水质，", "符合", "渔业水质标准", []⟩
theorem rule_1ff1733f35b3_31 (e : Evidence) :
    review check_1ff1733f35b3_31 e = .unmet ↔ gap check_1ff1733f35b3_31 e :=
  gap_iff check_1ff1733f35b3_31 e
example : tests check_1ff1733f35b3_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十七条（节选）　单位和个人实施水生生物增殖放流应当符合国家和本省有关水生生物增殖放流规定和标准，
标准规范核对
-/
def check_1ff1733f35b3_37 : Rule := ⟨.technical, "单位和个人实施水生生物增殖放流", "符合", "国家和本省有关水生生物增殖放流规定和标准", []⟩
theorem rule_1ff1733f35b3_37 (e : Evidence) :
    review check_1ff1733f35b3_37 e = .unmet ↔ gap check_1ff1733f35b3_37 e :=
  gap_iff check_1ff1733f35b3_37 e
example : tests check_1ff1733f35b3_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第六条（节选）　港口总体规划应当符合全省港口布局规划。
规划方案核对
-/
def check_8c2858cb0fb8_6 : Rule := ⟨.planning, "港口总体规划", "符合", "全省港口布局规划", []⟩
theorem rule_8c2858cb0fb8_6 (e : Evidence) :
    review check_8c2858cb0fb8_6 e = .unmet ↔ gap check_8c2858cb0fb8_6 e :=
  gap_iff check_8c2858cb0fb8_6 e
example : tests check_8c2858cb0fb8_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十五条（节选）　港口设施的建设应当符合强制性标准和技术规范，
标准规范核对
-/
def check_8c2858cb0fb8_15 : Rule := ⟨.technical, "港口设施的建设", "符合", "强制性标准和技术规范", []⟩
theorem rule_8c2858cb0fb8_15 (e : Evidence) :
    review check_8c2858cb0fb8_15 e = .unmet ↔ gap check_8c2858cb0fb8_15 e :=
  gap_iff check_8c2858cb0fb8_15 e
example : tests check_8c2858cb0fb8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十七条（节选）　湿地修复应当遵守国家和省有关湿地保护修复技术规范，
标准规范核对
-/
def check_bb778b941e24_37 : Rule := ⟨.technical, "湿地修复", "遵守", "国家和省有关湿地保护修复技术规范", []⟩
theorem rule_bb778b941e24_37 (e : Evidence) :
    review check_bb778b941e24_37 e = .unmet ↔ gap check_bb778b941e24_37 e :=
  gap_iff check_bb778b941e24_37 e
example : tests check_bb778b941e24_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第四条（节选）　燃气事业的发展应当遵循统一规划、安全第一、保障供应、有序竞争、规范服务、严格管理的原则。
并列原则核对
-/
def check_f8c3d578aea2_4 : Rule := ⟨.principles, "燃气事业的发展", "遵循", "统一规划", ["安全第一", "保障供应", "有序竞争", "规范服务", "严格管理"]⟩
theorem rule_f8c3d578aea2_4 (e : Evidence) :
    review check_f8c3d578aea2_4 e = .unmet ↔ gap check_f8c3d578aea2_4 e :=
  gap_iff check_f8c3d578aea2_4 e
example : tests check_f8c3d578aea2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第十条（节选）　燃气工程的勘察、设计、施工和监理，应当遵守有关法律、法规规定，
规定要求核对
-/
def check_f8c3d578aea2_10 : Rule := ⟨.provisions, "燃气工程的勘察、设计、施工和监理，", "遵守", "有关法律、法规规定", []⟩
theorem rule_f8c3d578aea2_10 (e : Evidence) :
    review check_f8c3d578aea2_10 e = .unmet ↔ gap check_f8c3d578aea2_10 e :=
  gap_iff check_f8c3d578aea2_10 e
example : tests check_f8c3d578aea2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十一条（节选）　锅炉房的建造设计方案，应当符合国家标准。
标准规范核对
-/
def check_1b573c856149_11 : Rule := ⟨.technical, "锅炉房的建造设计方案，", "符合", "国家标准", []⟩
theorem rule_1b573c856149_11 (e : Evidence) :
    review check_1b573c856149_11 e = .unmet ↔ gap check_1b573c856149_11 e :=
  gap_iff check_1b573c856149_11 e
example : tests check_1b573c856149_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十二条（节选）　生态环境服务机构及其从业人员接受委托提供生态环境相关服务的，应当遵守相关法律、法规、标准、技术规范等规定，
规定要求核对
-/
def check_2f965052cd82_22 : Rule := ⟨.provisions, "生态环境服务机构及其从业人员接受委托提供生态环境相关服务的，", "遵守", "相关法律、法规、标准、技术规范等规定", []⟩
theorem rule_2f965052cd82_22 (e : Evidence) :
    review check_2f965052cd82_22 e = .unmet ↔ gap check_2f965052cd82_22 e :=
  gap_iff check_2f965052cd82_22 e
example : tests check_2f965052cd82_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三条（节选）　电力事业发展应当坚持统筹规划、安全高效、清洁低碳、适度超前的原则，
并列原则核对
-/
def check_db3c70e51283_3 : Rule := ⟨.principles, "电力事业发展", "坚持", "统筹规划", ["安全高效", "清洁低碳", "适度超前"]⟩
theorem rule_db3c70e51283_3 (e : Evidence) :
    review check_db3c70e51283_3 e = .unmet ↔ gap check_db3c70e51283_3 e :=
  gap_iff check_db3c70e51283_3 e
example : tests check_db3c70e51283_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三条（节选）　知识产权保护和促进应当遵循激励创新、有效运用、严格保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_d649c9985651_3 : Rule := ⟨.principles, "知识产权保护和促进", "遵循", "激励创新", ["有效运用", "严格保护", "科学管理", "优化服务"]⟩
theorem rule_d649c9985651_3 (e : Evidence) :
    review check_d649c9985651_3 e = .unmet ↔ gap check_d649c9985651_3 e :=
  gap_iff check_d649c9985651_3 e
example : tests check_d649c9985651_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十一条（节选）　管道建设使用的管道产品及其附件的质量，应当符合国家相关技术规范的强制性要求。
规定要求核对
-/
def check_2076f8be197a_11 : Rule := ⟨.provisions, "管道建设使用的管道产品及其附件的质量，", "符合", "国家相关技术规范的强制性要求", []⟩
theorem rule_2076f8be197a_11 (e : Evidence) :
    review check_2076f8be197a_11 e = .unmet ↔ gap check_2076f8be197a_11 e :=
  gap_iff check_2076f8be197a_11 e
example : tests check_2076f8be197a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第四条（节选）　勘查、开采矿产资源应当遵守国家有关矿山安全、水土保持、土地复垦和环境保护等法律、法规规定，
规定要求核对
-/
def check_92bb65534183_4 : Rule := ⟨.provisions, "勘查、开采矿产资源", "遵守", "国家有关矿山安全、水土保持、土地复垦和环境保护等法律、法规规定", []⟩
theorem rule_92bb65534183_4 (e : Evidence) :
    review check_92bb65534183_4 e = .unmet ↔ gap check_92bb65534183_4 e :=
  gap_iff check_92bb65534183_4 e
example : tests check_92bb65534183_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第五条（节选）　矿产资源的勘查、开发利用和保护，必须符合矿产资源规划，
规划方案核对
-/
def check_92bb65534183_5 : Rule := ⟨.planning, "矿产资源的勘查、开发利用和保护，", "符合", "矿产资源规划", []⟩
theorem rule_92bb65534183_5 (e : Evidence) :
    review check_92bb65534183_5 e = .unmet ↔ gap check_92bb65534183_5 e :=
  gap_iff check_92bb65534183_5 e
example : tests check_92bb65534183_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十七条（节选）　养老机构的建设应当符合社会养老服务设施建设规划，
规划方案核对
-/
def check_cc537830a43c_17 : Rule := ⟨.planning, "养老机构的建设", "符合", "社会养老服务设施建设规划", []⟩
theorem rule_cc537830a43c_17 (e : Evidence) :
    review check_cc537830a43c_17 e = .unmet ↔ gap check_cc537830a43c_17 e :=
  gap_iff check_cc537830a43c_17 e
example : tests check_cc537830a43c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十条（节选）　养老机构的老年人居住用房、公共服务用房、活动用房和呼叫装置、照明、标识等设施设备，应当符合国家和省相关安全和质量的标准、规范。
规定要求核对
-/
def check_cc537830a43c_20 : Rule := ⟨.provisions, "养老机构的老年人居住用房、公共服务用房、活动用房和呼叫装置、照明、标识等设施设备，", "符合", "国家和省相关安全和质量的标准、规范", []⟩
theorem rule_cc537830a43c_20 (e : Evidence) :
    review check_cc537830a43c_20 e = .unmet ↔ gap check_cc537830a43c_20 e :=
  gap_iff check_cc537830a43c_20 e
example : tests check_cc537830a43c_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十九条（节选）　地方储备粮的质量应当符合国家粮食质量标准和食品安全标准，
标准规范核对
-/
def check_eb63b04da706_19 : Rule := ⟨.technical, "地方储备粮的质量", "符合", "国家粮食质量标准和食品安全标准", []⟩
theorem rule_eb63b04da706_19 (e : Evidence) :
    review check_eb63b04da706_19 e = .unmet ↔ gap check_eb63b04da706_19 e :=
  gap_iff check_eb63b04da706_19 e
example : tests check_eb63b04da706_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第四十一条（节选）　全装修成品住房使用的装修材料，应当符合保障人体健康和人身、财产安全的标准。
标准规范核对
-/
def check_1084ab218d70_41 : Rule := ⟨.technical, "全装修成品住房使用的装修材料，", "符合", "保障人体健康和人身、财产安全的标准", []⟩
theorem rule_1084ab218d70_41 (e : Evidence) :
    review check_1084ab218d70_41 e = .unmet ↔ gap check_1084ab218d70_41 e :=
  gap_iff check_1084ab218d70_41 e
example : tests check_1084ab218d70_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三条（节选）　从事计量活动应当遵循准确规范、诚信守法的原则。
并列原则核对
-/
def check_1bc26374fed5_3 : Rule := ⟨.principles, "从事计量活动", "遵循", "准确规范", ["诚信守法"]⟩
theorem rule_1bc26374fed5_3 (e : Evidence) :
    review check_1bc26374fed5_3 e = .unmet ↔ gap check_1bc26374fed5_3 e :=
  gap_iff check_1bc26374fed5_3 e
example : tests check_1bc26374fed5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第二十九条（节选）　房地产交易中的面积测量应当执行国家和省统一的技术规范和标准，
标准规范核对
-/
def check_1bc26374fed5_29 : Rule := ⟨.technical, "房地产交易中的面积测量", "执行", "国家和省统一的技术规范和标准", []⟩
theorem rule_1bc26374fed5_29 (e : Evidence) :
    review check_1bc26374fed5_29 e = .unmet ↔ gap check_1bc26374fed5_29 e :=
  gap_iff check_1bc26374fed5_29 e
example : tests check_1bc26374fed5_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三条（节选）　道路运输发展应当遵循统筹规划、合理引导、安全便捷、节能环保的原则，
并列原则核对
-/
def check_d5b278273081_3 : Rule := ⟨.principles, "道路运输发展", "遵循", "统筹规划", ["合理引导", "安全便捷", "节能环保"]⟩
theorem rule_d5b278273081_3 (e : Evidence) :
    review check_d5b278273081_3 e = .unmet ↔ gap check_d5b278273081_3 e :=
  gap_iff check_d5b278273081_3 e
example : tests check_d5b278273081_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第五十三条（节选）　从事机动车驾驶员培训经营的，其场地、设施设备、教学人员配备等应当符合机动车驾驶员培训经营的有关标准。
标准规范核对
-/
def check_d5b278273081_53 : Rule := ⟨.technical, "从事机动车驾驶员培训经营的，其场地、设施设备、教学人员配备等", "符合", "机动车驾驶员培训经营的有关标准", []⟩
theorem rule_d5b278273081_53 (e : Evidence) :
    review check_d5b278273081_53 e = .unmet ↔ gap check_d5b278273081_53 e :=
  gap_iff check_d5b278273081_53 e
example : tests check_d5b278273081_53 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第九条（节选）　在钱塘江河道从事防洪、治涝、灌溉、航运、供水、渔业生产、围垦和建设水力发电设施、水污染防治设施以及旅游开发、港口建设、地下水开发利用等活动，应当符合综合规划和河道建设规划、河口治理规划等专业规划。
规划方案核对
-/
def check_8361e885f9b8_9 : Rule := ⟨.planning, "在钱塘江河道从事防洪、治涝、灌溉、航运、供水、渔业生产、围垦和建设水力发电设施、水污染防治设施以及旅游开发、港口建设、地下水开发利用等活动，", "符合", "综合规划和河道建设规划、河口治理规划等专业规划", []⟩
theorem rule_8361e885f9b8_9 (e : Evidence) :
    review check_8361e885f9b8_9 e = .unmet ↔ gap check_8361e885f9b8_9 e :=
  gap_iff check_8361e885f9b8_9 e
example : tests check_8361e885f9b8_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十一条（节选）　在铁路线路安全保护区内和铁路沿线从事与铁路安全有关的活动，应当遵守《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规的规定。
规定要求核对
-/
def check_e87d283d2616_21 : Rule := ⟨.provisions, "在铁路线路安全保护区内和铁路沿线从事与铁路安全有关的活动，", "遵守", "《中华人民共和国铁路法》《铁路安全管理条例》等法律、行政法规的规定", []⟩
theorem rule_e87d283d2616_21 (e : Evidence) :
    review check_e87d283d2616_21 e = .unmet ↔ gap check_e87d283d2616_21 e :=
  gap_iff check_e87d283d2616_21 e
example : tests check_e87d283d2616_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十四条（节选）　铁路用地利用应当符合所在地国土空间规划和用途管制要求。
规定要求核对
-/
def check_e87d283d2616_34 : Rule := ⟨.provisions, "铁路用地利用", "符合", "所在地国土空间规划和用途管制要求", []⟩
theorem rule_e87d283d2616_34 (e : Evidence) :
    review check_e87d283d2616_34 e = .unmet ↔ gap check_e87d283d2616_34 e :=
  gap_iff check_e87d283d2616_34 e
example : tests check_e87d283d2616_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第九条（节选）　专用地震监测台网、强震动监测设施的建设应当符合国家标准、行业标准，
标准规范核对
-/
def check_3c5f1e60fb23_9 : Rule := ⟨.technical, "专用地震监测台网、强震动监测设施的建设", "符合", "国家标准、行业标准", []⟩
theorem rule_3c5f1e60fb23_9 (e : Evidence) :
    review check_3c5f1e60fb23_9 e = .unmet ↔ gap check_3c5f1e60fb23_9 e :=
  gap_iff check_3c5f1e60fb23_9 e
example : tests check_3c5f1e60fb23_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三条（节选）　院前医疗急救应当坚持城乡统筹、平急结合、规范高效和数智赋能的原则。
并列原则核对
-/
def check_eadb481e1c82_3 : Rule := ⟨.principles, "院前医疗急救", "坚持", "城乡统筹", ["平急结合", "规范高效和数智赋能"]⟩
theorem rule_eadb481e1c82_3 (e : Evidence) :
    review check_eadb481e1c82_3 e = .unmet ↔ gap check_eadb481e1c82_3 e :=
  gap_iff check_eadb481e1c82_3 e
example : tests check_eadb481e1c82_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第十六条（节选）　急救中心、急救站应当符合医疗机构设置规划和基本标准，
标准规范核对
-/
def check_eadb481e1c82_16 : Rule := ⟨.technical, "急救中心、急救站", "符合", "医疗机构设置规划和基本标准", []⟩
theorem rule_eadb481e1c82_16 (e : Evidence) :
    review check_eadb481e1c82_16 e = .unmet ↔ gap check_eadb481e1c82_16 e :=
  gap_iff check_eadb481e1c82_16 e
example : tests check_eadb481e1c82_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三条（节选）　预算的审查监督，应当遵循全面规范、公开透明、突出重点、讲求实效的原则。
并列原则核对
-/
def check_010f64d20836_3 : Rule := ⟨.principles, "预算的审查监督，", "遵循", "全面规范", ["公开透明", "突出重点", "讲求实效"]⟩
theorem rule_010f64d20836_3 (e : Evidence) :
    review check_010f64d20836_3 e = .unmet ↔ gap check_010f64d20836_3 e :=
  gap_iff check_010f64d20836_3 e
example : tests check_010f64d20836_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十二条（节选）　风景名胜区详细规划应当符合风景名胜区总体规划。
规划方案核对
-/
def check_5e3d94522811_12 : Rule := ⟨.planning, "风景名胜区详细规划", "符合", "风景名胜区总体规划", []⟩
theorem rule_5e3d94522811_12 (e : Evidence) :
    review check_5e3d94522811_12 e = .unmet ↔ gap check_5e3d94522811_12 e :=
  gap_iff check_5e3d94522811_12 e
example : tests check_5e3d94522811_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第十四条（节选）　风景名胜区内风景名胜区详细规划编制范围外的镇规划、乡和村庄规划，应当符合风景名胜区总体规划的要求。
规划方案核对
-/
def check_5e3d94522811_14 : Rule := ⟨.planning, "风景名胜区内风景名胜区详细规划编制范围外的镇规划、乡和村庄规划，", "符合", "风景名胜区总体规划的要求", []⟩
theorem rule_5e3d94522811_14 (e : Evidence) :
    review check_5e3d94522811_14 e = .unmet ↔ gap check_5e3d94522811_14 e :=
  gap_iff check_5e3d94522811_14 e
example : tests check_5e3d94522811_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十二条（节选）　风景名胜区内的各项建设应当符合风景名胜区规划。
规划方案核对
-/
def check_5e3d94522811_22 : Rule := ⟨.planning, "风景名胜区内的各项建设", "符合", "风景名胜区规划", []⟩
theorem rule_5e3d94522811_22 (e : Evidence) :
    review check_5e3d94522811_22 e = .unmet ↔ gap check_5e3d94522811_22 e :=
  gap_iff check_5e3d94522811_22 e
example : tests check_5e3d94522811_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第五条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营活动应当符合食品安全、环境保护、消防、安全生产等要求，
规定要求核对
-/
def check_e8f2963ffbec_5 : Rule := ⟨.provisions, "食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营活动", "符合", "食品安全、环境保护、消防、安全生产等要求", []⟩
theorem rule_e8f2963ffbec_5 (e : Evidence) :
    review check_e8f2963ffbec_5 e = .unmet ↔ gap check_e8f2963ffbec_5 e :=
  gap_iff check_e8f2963ffbec_5 e
example : tests check_e8f2963ffbec_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十八条（节选）　饮用水水源保护区的水质应当符合国家规定的水质标准。
标准规范核对
-/
def check_438db5583ffe_18 : Rule := ⟨.technical, "饮用水水源保护区的水质", "符合", "国家规定的水质标准", []⟩
theorem rule_438db5583ffe_18 (e : Evidence) :
    review check_438db5583ffe_18 e = .unmet ↔ gap check_438db5583ffe_18 e :=
  gap_iff check_438db5583ffe_18 e
example : tests check_438db5583ffe_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三条（节选）　民间融资应当遵循依法守信、平等自愿、风险自负的原则，
并列原则核对
-/
def check_4dca232a2ed6_3 : Rule := ⟨.principles, "民间融资", "遵循", "依法守信", ["平等自愿", "风险自负"]⟩
theorem rule_4dca232a2ed6_3 (e : Evidence) :
    review check_4dca232a2ed6_3 e = .unmet ↔ gap check_4dca232a2ed6_3 e :=
  gap_iff check_4dca232a2ed6_3 e
example : tests check_4dca232a2ed6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

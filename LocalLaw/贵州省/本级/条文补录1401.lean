import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十七条（节选）　用于义务植树的苗木，应当符合规定的品种和标准。
标准规范核对
-/
def check_2893ef6bba5b_17 : Rule := ⟨.technical, "用于义务植树的苗木，", "符合", "规定的品种和标准", []⟩
theorem rule_2893ef6bba5b_17 (e : Evidence) :
    review check_2893ef6bba5b_17 e = .unmet ↔ gap check_2893ef6bba5b_17 e :=
  gap_iff check_2893ef6bba5b_17 e
example : tests check_2893ef6bba5b_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十六条（节选）　在乌江流域沿岸铺设石油天然气、化工液体管道应当符合河湖岸线保护规划和生态环境保护要求。
规定要求核对
-/
def check_560d0390d2af_16 : Rule := ⟨.provisions, "在乌江流域沿岸铺设石油天然气、化工液体管道", "符合", "河湖岸线保护规划和生态环境保护要求", []⟩
theorem rule_560d0390d2af_16 (e : Evidence) :
    review check_560d0390d2af_16 e = .unmet ↔ gap check_560d0390d2af_16 e :=
  gap_iff check_560d0390d2af_16 e
example : tests check_560d0390d2af_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二十五条（节选）　乌江流域水资源的开发利用保护应当符合流域保护综合规划及水功能区划、生态流量、航道流量管控目标的要求，
规定要求核对
-/
def check_560d0390d2af_25 : Rule := ⟨.provisions, "乌江流域水资源的开发利用保护", "符合", "流域保护综合规划及水功能区划、生态流量、航道流量管控目标的要求", []⟩
theorem rule_560d0390d2af_25 (e : Evidence) :
    review check_560d0390d2af_25 e = .unmet ↔ gap check_560d0390d2af_25 e :=
  gap_iff check_560d0390d2af_25 e
example : tests check_560d0390d2af_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第十六条（节选）　经营者依法自主定价，应当遵循公平、合法和诚实信用的原则，
并列原则核对
-/
def check_8eee5ecba6a4_16 : Rule := ⟨.principles, "经营者依法自主定价，", "遵循", "公平", ["合法和诚实信用"]⟩
theorem rule_8eee5ecba6a4_16 (e : Evidence) :
    review check_8eee5ecba6a4_16 e = .unmet ↔ gap check_8eee5ecba6a4_16 e :=
  gap_iff check_8eee5ecba6a4_16 e
example : tests check_8eee5ecba6a4_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十五条（节选）　传统村落保护范围内新建、改建基础设施和公共服务设施，应当符合保护和发展规划，
规划方案核对
-/
def check_bc7c48a1e45f_25 : Rule := ⟨.planning, "传统村落保护范围内新建、改建基础设施和公共服务设施，", "符合", "保护和发展规划", []⟩
theorem rule_bc7c48a1e45f_25 (e : Evidence) :
    review check_bc7c48a1e45f_25 e = .unmet ↔ gap check_bc7c48a1e45f_25 e :=
  gap_iff check_bc7c48a1e45f_25 e
example : tests check_bc7c48a1e45f_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十四条（节选）　涉及国家安全、国家利益和重大社会公共利益的职务科技成果的转化，应当符合国家和省的有关规定。
规定要求核对
-/
def check_cbe903034ad2_14 : Rule := ⟨.provisions, "涉及国家安全、国家利益和重大社会公共利益的职务科技成果的转化，", "符合", "国家和省的有关规定", []⟩
theorem rule_cbe903034ad2_14 (e : Evidence) :
    review check_cbe903034ad2_14 e = .unmet ↔ gap check_cbe903034ad2_14 e :=
  gap_iff check_cbe903034ad2_14 e
example : tests check_cbe903034ad2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十五条（节选）　科技中介服务机构为技术交易提供交易场所、信息平台及信息检索、加工与分析、评估、经纪等服务，应当遵循公正、客观的原则，
并列原则核对
-/
def check_cbe903034ad2_35 : Rule := ⟨.principles, "科技中介服务机构为技术交易提供交易场所、信息平台及信息检索、加工与分析、评估、经纪等服务，", "遵循", "公正", ["客观"]⟩
theorem rule_cbe903034ad2_35 (e : Evidence) :
    review check_cbe903034ad2_35 e = .unmet ↔ gap check_cbe903034ad2_35 e :=
  gap_iff check_cbe903034ad2_35 e
example : tests check_cbe903034ad2_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第九条（节选）　县级以上人民政府相关部门编制的信息化发展专项规划，应当符合本行政区域信息化发展规划和上一级信息化发展专项规划，
规划方案核对
-/
def check_ad01ba2e01b0_9 : Rule := ⟨.planning, "县级以上人民政府相关部门编制的信息化发展专项规划，", "符合", "本行政区域信息化发展规划和上一级信息化发展专项规划", []⟩
theorem rule_ad01ba2e01b0_9 (e : Evidence) :
    review check_ad01ba2e01b0_9 e = .unmet ↔ gap check_ad01ba2e01b0_9 e :=
  gap_iff check_ad01ba2e01b0_9 e
example : tests check_ad01ba2e01b0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第四条（节选）　信息基础设施建设应当遵循统筹规划、适度超前、绿色低碳、互通共享、安全可控、市场运作的原则。
并列原则核对
-/
def check_ab2b47c563df_4 : Rule := ⟨.principles, "信息基础设施建设", "遵循", "统筹规划", ["适度超前", "绿色低碳", "互通共享", "安全可控", "市场运作"]⟩
theorem rule_ab2b47c563df_4 (e : Evidence) :
    review check_ab2b47c563df_4 e = .unmet ↔ gap check_ab2b47c563df_4 e :=
  gap_iff check_ab2b47c563df_4 e
example : tests check_ab2b47c563df_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十八条（节选）　附挂的设施设备及其施工应当符合相关标准和安全管理要求，
规定要求核对
-/
def check_ab2b47c563df_18 : Rule := ⟨.provisions, "附挂的设施设备及其施工", "符合", "相关标准和安全管理要求", []⟩
theorem rule_ab2b47c563df_18 (e : Evidence) :
    review check_ab2b47c563df_18 e = .unmet ↔ gap check_ab2b47c563df_18 e :=
  gap_iff check_ab2b47c563df_18 e
example : tests check_ab2b47c563df_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十三条（节选）　信息基础设施建设应当符合电磁辐射安全标准。
标准规范核对
-/
def check_ab2b47c563df_23 : Rule := ⟨.technical, "信息基础设施建设", "符合", "电磁辐射安全标准", []⟩
theorem rule_ab2b47c563df_23 (e : Evidence) :
    review check_ab2b47c563df_23 e = .unmet ↔ gap check_ab2b47c563df_23 e :=
  gap_iff check_ab2b47c563df_23 e
example : tests check_ab2b47c563df_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第十六条（节选）　公共文化设施的设计与建设应当符合布局合理、功能科学、节能环保、安全实用的要求，
规定要求核对
-/
def check_9e8339ab0789_16 : Rule := ⟨.provisions, "公共文化设施的设计与建设", "符合", "布局合理、功能科学、节能环保、安全实用的要求", []⟩
theorem rule_9e8339ab0789_16 (e : Evidence) :
    review check_9e8339ab0789_16 e = .unmet ↔ gap check_9e8339ab0789_16 e :=
  gap_iff check_9e8339ab0789_16 e
example : tests check_9e8339ab0789_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十八条（节选）　新建、改建和扩建城镇居住区应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_452161a4cf5b_18 : Rule := ⟨.technical, "新建、改建和扩建城镇居住区", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_452161a4cf5b_18 (e : Evidence) :
    review check_452161a4cf5b_18 e = .unmet ↔ gap check_452161a4cf5b_18 e :=
  gap_iff check_452161a4cf5b_18 e
example : tests check_452161a4cf5b_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十四条（节选）　单位和个人经销的农业机械产品必须符合国家有关技术标准，
标准规范核对
-/
def check_ab3ae86e2ad9_14 : Rule := ⟨.technical, "单位和个人经销的农业机械产品", "符合", "国家有关技术标准", []⟩
theorem rule_ab3ae86e2ad9_14 (e : Evidence) :
    review check_ab3ae86e2ad9_14 e = .unmet ↔ gap check_ab3ae86e2ad9_14 e :=
  gap_iff check_ab3ae86e2ad9_14 e
example : tests check_ab3ae86e2ad9_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第九条（节选）　农村供水规划应当符合国土空间总体规划，
规划方案核对
-/
def check_3d1bfafba0a0_9 : Rule := ⟨.planning, "农村供水规划", "符合", "国土空间总体规划", []⟩
theorem rule_3d1bfafba0a0_9 (e : Evidence) :
    review check_3d1bfafba0a0_9 e = .unmet ↔ gap check_3d1bfafba0a0_9 e :=
  gap_iff check_3d1bfafba0a0_9 e
example : tests check_3d1bfafba0a0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十三条（节选）　农村供水工程的勘察、设计、施工、监理应当符合国家和本省有关规定，
规定要求核对
-/
def check_3d1bfafba0a0_13 : Rule := ⟨.provisions, "农村供水工程的勘察、设计、施工、监理", "符合", "国家和本省有关规定", []⟩
theorem rule_3d1bfafba0a0_13 (e : Evidence) :
    review check_3d1bfafba0a0_13 e = .unmet ↔ gap check_3d1bfafba0a0_13 e :=
  gap_iff check_3d1bfafba0a0_13 e
example : tests check_3d1bfafba0a0_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第十七条（节选）　监督检查部门调查涉嫌不正当竞争行为，应当遵守《中华人民共和国行政强制法》和其他有关法律、行政法规的规定，
规定要求核对
-/
def check_023d3308a771_17 : Rule := ⟨.provisions, "监督检查部门调查涉嫌不正当竞争行为，", "遵守", "《中华人民共和国行政强制法》和其他有关法律、行政法规的规定", []⟩
theorem rule_023d3308a771_17 (e : Evidence) :
    review check_023d3308a771_17 e = .unmet ↔ gap check_023d3308a771_17 e :=
  gap_iff check_023d3308a771_17 e
example : tests check_023d3308a771_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第二十条（节选）　对古茶树的开发利用，应当符合所在地县级以上人民政府批准的古茶树保护、管理和利用专项规划，
规划方案核对
-/
def check_6ef9cc845d8f_20 : Rule := ⟨.planning, "对古茶树的开发利用，", "符合", "所在地县级以上人民政府批准的古茶树保护、管理和利用专项规划", []⟩
theorem rule_6ef9cc845d8f_20 (e : Evidence) :
    review check_6ef9cc845d8f_20 e = .unmet ↔ gap check_6ef9cc845d8f_20 e :=
  gap_iff check_6ef9cc845d8f_20 e
example : tests check_6ef9cc845d8f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三条（节选）　噪声污染防治应当坚持统筹规划、源头防控、分类管理、社会共治、损害担责的原则。
并列原则核对
-/
def check_b581e6e7ef0b_3 : Rule := ⟨.principles, "噪声污染防治", "坚持", "统筹规划", ["源头防控", "分类管理", "社会共治", "损害担责"]⟩
theorem rule_b581e6e7ef0b_3 (e : Evidence) :
    review check_b581e6e7ef0b_3 e = .unmet ↔ gap check_b581e6e7ef0b_3 e :=
  gap_iff check_b581e6e7ef0b_3 e
example : tests check_b581e6e7ef0b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第三条（节选）　国家通用语言文字的使用应当符合国家颁布的规范和标准。
标准规范核对
-/
def check_16e2b46b2076_3 : Rule := ⟨.technical, "国家通用语言文字的使用", "符合", "国家颁布的规范和标准", []⟩
theorem rule_16e2b46b2076_3 (e : Evidence) :
    review check_16e2b46b2076_3 e = .unmet ↔ gap check_16e2b46b2076_3 e :=
  gap_iff check_16e2b46b2076_3 e
example : tests check_16e2b46b2076_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第三条（节选）　土地整治应当符合土地利用总体规划和土地整治专项规划，
规划方案核对
-/
def check_02ae5f3ccc9d_3 : Rule := ⟨.planning, "土地整治", "符合", "土地利用总体规划和土地整治专项规划", []⟩
theorem rule_02ae5f3ccc9d_3 (e : Evidence) :
    review check_02ae5f3ccc9d_3 e = .unmet ↔ gap check_02ae5f3ccc9d_3 e :=
  gap_iff check_02ae5f3ccc9d_3 e
example : tests check_02ae5f3ccc9d_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十六条（节选）　土地整治后的耕地耕作层、平整度、灌排水条件、道路以及生态保护措施等，应当符合省人民政府国土资源行政主管部门制定的工程技术标准。
标准规范核对
-/
def check_02ae5f3ccc9d_16 : Rule := ⟨.technical, "土地整治后的耕地耕作层、平整度、灌排水条件、道路以及生态保护措施等，", "符合", "省人民政府国土资源行政主管部门制定的工程技术标准", []⟩
theorem rule_02ae5f3ccc9d_16 (e : Evidence) :
    review check_02ae5f3ccc9d_16 e = .unmet ↔ gap check_02ae5f3ccc9d_16 e :=
  gap_iff check_02ae5f3ccc9d_16 e
example : tests check_02ae5f3ccc9d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十七条（节选）　开发利用地下空间，应当符合国土空间规划要求，
规划方案核对
-/
def check_8fb18be3bb51_47 : Rule := ⟨.planning, "开发利用地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_8fb18be3bb51_47 (e : Evidence) :
    review check_8fb18be3bb51_47 e = .unmet ↔ gap check_8fb18be3bb51_47 e :=
  gap_iff check_8fb18be3bb51_47 e
example : tests check_8fb18be3bb51_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、节约土地、集约发展和先规划后建设的原则，
并列原则核对
-/
def check_92bb440979f4_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "节约土地", "集约发展和先规划后建设"]⟩
theorem rule_92bb440979f4_3 (e : Evidence) :
    review check_92bb440979f4_3 e = .unmet ↔ gap check_92bb440979f4_3 e :=
  gap_iff check_92bb440979f4_3 e
example : tests check_92bb440979f4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第十二条（节选）　编制城乡规划应当遵守国家法律、法规和有关标准。
标准规范核对
-/
def check_92bb440979f4_12 : Rule := ⟨.technical, "编制城乡规划", "遵守", "国家法律、法规和有关标准", []⟩
theorem rule_92bb440979f4_12 (e : Evidence) :
    review check_92bb440979f4_12 e = .unmet ↔ gap check_92bb440979f4_12 e :=
  gap_iff check_92bb440979f4_12 e
example : tests check_92bb440979f4_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十五条（节选）　公共汽车站牌应当符合国家有关标准，
标准规范核对
-/
def check_92abd2f60118_15 : Rule := ⟨.technical, "公共汽车站牌", "符合", "国家有关标准", []⟩
theorem rule_92abd2f60118_15 (e : Evidence) :
    review check_92abd2f60118_15 e = .unmet ↔ gap check_92abd2f60118_15 e :=
  gap_iff check_92abd2f60118_15 e
example : tests check_92abd2f60118_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第八条（节选）　城市建筑物、构筑物和其他设施应当符合国家和省的城市容貌标准，
标准规范核对
-/
def check_6e072db017af_8 : Rule := ⟨.technical, "城市建筑物、构筑物和其他设施", "符合", "国家和省的城市容貌标准", []⟩
theorem rule_6e072db017af_8 (e : Evidence) :
    review check_6e072db017af_8 e = .unmet ↔ gap check_6e072db017af_8 e :=
  gap_iff check_6e072db017af_8 e
example : tests check_6e072db017af_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第九条（节选）　在新建、改建的建筑物、构筑物安装护栏、托架、公用电视接收系统、遮阳棚等设施，应当符合国家和省的城市容貌标准，
标准规范核对
-/
def check_6e072db017af_9 : Rule := ⟨.technical, "在新建、改建的建筑物、构筑物安装护栏、托架、公用电视接收系统、遮阳棚等设施，", "符合", "国家和省的城市容貌标准", []⟩
theorem rule_6e072db017af_9 (e : Evidence) :
    review check_6e072db017af_9 e = .unmet ↔ gap check_6e072db017af_9 e :=
  gap_iff check_6e072db017af_9 e
example : tests check_6e072db017af_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第三十八条（节选）　设置城市环境卫生设施应当符合国家和省规定的城市环境卫生标准。
标准规范核对
-/
def check_6e072db017af_38 : Rule := ⟨.technical, "设置城市环境卫生设施", "符合", "国家和省规定的城市环境卫生标准", []⟩
theorem rule_6e072db017af_38 (e : Evidence) :
    review check_6e072db017af_38 e = .unmet ↔ gap check_6e072db017af_38 e :=
  gap_iff check_6e072db017af_38 e
example : tests check_6e072db017af_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三条（节选）　房地产开发应当符合城镇规划、土地利用总体规划、年度建设用地计划、房地产开发年度计划等要求。
规定要求核对
-/
def check_ccc6e08697fc_3 : Rule := ⟨.provisions, "房地产开发", "符合", "城镇规划、土地利用总体规划、年度建设用地计划、房地产开发年度计划等要求", []⟩
theorem rule_ccc6e08697fc_3 (e : Evidence) :
    review check_ccc6e08697fc_3 e = .unmet ↔ gap check_ccc6e08697fc_3 e :=
  gap_iff check_ccc6e08697fc_3 e
example : tests check_ccc6e08697fc_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第八条（节选）　各资质等级企业的条件应当符合国家有关规定。
规定要求核对
-/
def check_ccc6e08697fc_8 : Rule := ⟨.provisions, "各资质等级企业的条件", "符合", "国家有关规定", []⟩
theorem rule_ccc6e08697fc_8 (e : Evidence) :
    review check_ccc6e08697fc_8 e = .unmet ↔ gap check_ccc6e08697fc_8 e :=
  gap_iff check_ccc6e08697fc_8 e
example : tests check_ccc6e08697fc_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第十九条（节选）　房地产项目的开发建设，应当符合有关法律、法规的规定和建筑工程质量、安全、节能、环保标准以及建筑工程勘察、设计、施工技术规范和住宅产业化技术要求。
标准规范核对
-/
def check_ccc6e08697fc_19 : Rule := ⟨.technical, "房地产项目的开发建设，", "符合", "有关法律、法规的规定和建筑工程质量、安全、节能、环保标准以及建筑工程勘察、设计、施工技术规范和住宅产业化技术要求", []⟩
theorem rule_ccc6e08697fc_19 (e : Evidence) :
    review check_ccc6e08697fc_19 e = .unmet ↔ gap check_ccc6e08697fc_19 e :=
  gap_iff check_ccc6e08697fc_19 e
example : tests check_ccc6e08697fc_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第九条（节选）　燃气设施建设项目应当符合城乡规划、城镇燃气发展规划。
规划方案核对
-/
def check_fd9490a6d090_9 : Rule := ⟨.planning, "燃气设施建设项目", "符合", "城乡规划、城镇燃气发展规划", []⟩
theorem rule_fd9490a6d090_9 (e : Evidence) :
    review check_fd9490a6d090_9 e = .unmet ↔ gap check_fd9490a6d090_9 e :=
  gap_iff check_fd9490a6d090_9 e
example : tests check_fd9490a6d090_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第三条（节选）　基本农田保护应当坚持全面规划、合理利用、用养结合、严格管理的原则。
并列原则核对
-/
def check_a5f4787c5811_3 : Rule := ⟨.principles, "基本农田保护", "坚持", "全面规划", ["合理利用", "用养结合", "严格管理"]⟩
theorem rule_a5f4787c5811_3 (e : Evidence) :
    review check_a5f4787c5811_3 e = .unmet ↔ gap check_a5f4787c5811_3 e :=
  gap_iff check_a5f4787c5811_3 e
example : tests check_a5f4787c5811_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第十三条（节选）　扶贫对象精准识别和贫困县、贫困乡镇、贫困村和贫困户脱贫认定，应当坚持客观公正、程序规范、民主评议、严格评估、群众认可、社会认同的原则。
并列原则核对
-/
def check_fbfe4831ebdb_13 : Rule := ⟨.principles, "扶贫对象精准识别和贫困县、贫困乡镇、贫困村和贫困户脱贫认定，", "坚持", "客观公正", ["程序规范", "民主评议", "严格评估", "群众认可", "社会认同"]⟩
theorem rule_fbfe4831ebdb_13 (e : Evidence) :
    review check_fbfe4831ebdb_13 e = .unmet ↔ gap check_fbfe4831ebdb_13 e :=
  gap_iff check_fbfe4831ebdb_13 e
example : tests check_fbfe4831ebdb_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第十九条（节选）　处理个人信息应当符合法律、行政法规的规定。
规定要求核对
-/
def check_825fbb2010b8_19 : Rule := ⟨.provisions, "处理个人信息", "符合", "法律、行政法规的规定", []⟩
theorem rule_825fbb2010b8_19 (e : Evidence) :
    review check_825fbb2010b8_19 e = .unmet ↔ gap check_825fbb2010b8_19 e :=
  gap_iff check_825fbb2010b8_19 e
example : tests check_825fbb2010b8_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二条（节选）　涉及国家秘密的大数据安全保障，还应当遵守《中华人民共和国保守国家秘密法》等法律、法规的规定。
规定要求核对
-/
def check_a29264758ec6_2 : Rule := ⟨.provisions, "涉及国家秘密的大数据安全保障，还", "遵守", "《中华人民共和国保守国家秘密法》等法律、法规的规定", []⟩
theorem rule_a29264758ec6_2 (e : Evidence) :
    review check_a29264758ec6_2 e = .unmet ↔ gap check_a29264758ec6_2 e :=
  gap_iff check_a29264758ec6_2 e
example : tests check_a29264758ec6_2 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第三十条（节选）　采集、存储、使用、处理人脸、指纹、基因、疾病等生物特征数据，应当遵守法律、法规的规定，
规定要求核对
-/
def check_a29264758ec6_30 : Rule := ⟨.provisions, "采集、存储、使用、处理人脸、指纹、基因、疾病等生物特征数据，", "遵守", "法律、法规的规定", []⟩
theorem rule_a29264758ec6_30 (e : Evidence) :
    review check_a29264758ec6_30 e = .unmet ↔ gap check_a29264758ec6_30 e :=
  gap_iff check_a29264758ec6_30 e
example : tests check_a29264758ec6_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十三条（节选）　机动车和非道路移动机械及其发动机生产企业和销售企业，在本省生产和销售新生产的机动车和非道路移动机械及其发动机的，应当符合本省执行的国家排放标准。
标准规范核对
-/
def check_af8aece8f9ad_43 : Rule := ⟨.technical, "机动车和非道路移动机械及其发动机生产企业和销售企业，在本省生产和销售新生产的机动车和非道路移动机械及其发动机的，", "符合", "本省执行的国家排放标准", []⟩
theorem rule_af8aece8f9ad_43 (e : Evidence) :
    review check_af8aece8f9ad_43 e = .unmet ↔ gap check_af8aece8f9ad_43 e :=
  gap_iff check_af8aece8f9ad_43 e
example : tests check_af8aece8f9ad_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第三条（节选）　学生人身伤害事故的预防应当坚持安全优先、多方配合、共同负责的原则。
并列原则核对
-/
def check_df810be7c986_3 : Rule := ⟨.principles, "学生人身伤害事故的预防", "坚持", "安全优先", ["多方配合", "共同负责"]⟩
theorem rule_df810be7c986_3 (e : Evidence) :
    review check_df810be7c986_3 e = .unmet ↔ gap check_df810be7c986_3 e :=
  gap_iff check_df810be7c986_3 e
example : tests check_df810be7c986_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第六条（节选）　新闻单位对技防设施涉密事项进行的公开报道，应当遵守国家有关保密规定。
规定要求核对
-/
def check_5f40d56fd4fe_6 : Rule := ⟨.provisions, "新闻单位对技防设施涉密事项进行的公开报道，", "遵守", "国家有关保密规定", []⟩
theorem rule_5f40d56fd4fe_6 (e : Evidence) :
    review check_5f40d56fd4fe_6 e = .unmet ↔ gap check_5f40d56fd4fe_6 e :=
  gap_iff check_5f40d56fd4fe_6 e
example : tests check_5f40d56fd4fe_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十八条（节选）　在安顺屯堡文化遗产保护范围内进行的道路、电力、通讯、有线电视和给排水等项目施工建设，其施工建设方案应当符合安顺屯堡文化遗产保护规划，
规划方案核对
-/
def check_f0a9db752601_18 : Rule := ⟨.planning, "在安顺屯堡文化遗产保护范围内进行的道路、电力、通讯、有线电视和给排水等项目施工建设，其施工建设方案", "符合", "安顺屯堡文化遗产保护规划", []⟩
theorem rule_f0a9db752601_18 (e : Evidence) :
    review check_f0a9db752601_18 e = .unmet ↔ gap check_f0a9db752601_18 e :=
  gap_iff check_f0a9db752601_18 e
example : tests check_f0a9db752601_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第十九条（节选）　安顺屯堡文化遗产所有者和使用者应当遵守国家有关治安、消防法律法规，
规定要求核对
-/
def check_f0a9db752601_19 : Rule := ⟨.provisions, "安顺屯堡文化遗产所有者和使用者", "遵守", "国家有关治安、消防法律法规", []⟩
theorem rule_f0a9db752601_19 (e : Evidence) :
    review check_f0a9db752601_19 e = .unmet ↔ gap check_f0a9db752601_19 e :=
  gap_iff check_f0a9db752601_19 e
example : tests check_f0a9db752601_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十一条（节选）　涉及宗教内容的出版物，应当符合国家出版管理的规定和其他相关规定。
规定要求核对
-/
def check_5ca8e990f689_41 : Rule := ⟨.provisions, "涉及宗教内容的出版物，", "符合", "国家出版管理的规定和其他相关规定", []⟩
theorem rule_5ca8e990f689_41 (e : Evidence) :
    review check_5ca8e990f689_41 e = .unmet ↔ gap check_5ca8e990f689_41 e :=
  gap_iff check_5ca8e990f689_41 e
example : tests check_5ca8e990f689_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十三条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_5ca8e990f689_43 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_5ca8e990f689_43 (e : Evidence) :
    review check_5ca8e990f689_43 e = .unmet ↔ gap check_5ca8e990f689_43 e :=
  gap_iff check_5ca8e990f689_43 e
example : tests check_5ca8e990f689_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十五条（节选）　外国人在本省进行宗教活动，应当遵守中国的法律、法规、规章的有关规定，
规定要求核对
-/
def check_5ca8e990f689_55 : Rule := ⟨.provisions, "外国人在本省进行宗教活动，", "遵守", "中国的法律、法规、规章的有关规定", []⟩
theorem rule_5ca8e990f689_55 (e : Evidence) :
    review check_5ca8e990f689_55 e = .unmet ↔ gap check_5ca8e990f689_55 e :=
  gap_iff check_5ca8e990f689_55 e
example : tests check_5ca8e990f689_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十七条（节选）　兴建水库大坝，应当符合国家规定的水库大坝安全技术标准。
标准规范核对
-/
def check_76fa98a93921_17 : Rule := ⟨.technical, "兴建水库大坝，", "符合", "国家规定的水库大坝安全技术标准", []⟩
theorem rule_76fa98a93921_17 (e : Evidence) :
    review check_76fa98a93921_17 e = .unmet ↔ gap check_76fa98a93921_17 e :=
  gap_iff check_76fa98a93921_17 e
example : tests check_76fa98a93921_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第六条（节选）　实施市政公用事业特许经营，应当遵循公开、公平、公正、公共利益优先和有偿使用的原则。
并列原则核对
-/
def check_68dfe638cb55_6 : Rule := ⟨.principles, "实施市政公用事业特许经营，", "遵循", "公开", ["公平", "公正", "公共利益优先和有偿使用"]⟩
theorem rule_68dfe638cb55_6 (e : Evidence) :
    review check_68dfe638cb55_6 e = .unmet ↔ gap check_68dfe638cb55_6 e :=
  gap_iff check_68dfe638cb55_6 e
example : tests check_68dfe638cb55_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十一条（节选）　广播电视覆盖网的设备，必须符合国家规定的技术标准和行业标准。
标准规范核对
-/
def check_375899f30040_21 : Rule := ⟨.technical, "广播电视覆盖网的设备，", "符合", "国家规定的技术标准和行业标准", []⟩
theorem rule_375899f30040_21 (e : Evidence) :
    review check_375899f30040_21 e = .unmet ↔ gap check_375899f30040_21 e :=
  gap_iff check_375899f30040_21 e
example : tests check_375899f30040_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十五条（节选）　建设工程服务机构和监理单位收取服务费应当符合国家和省的有关规定。
规定要求核对
-/
def check_314e16b7b217_35 : Rule := ⟨.provisions, "建设工程服务机构和监理单位收取服务费", "符合", "国家和省的有关规定", []⟩
theorem rule_314e16b7b217_35 (e : Evidence) :
    review check_314e16b7b217_35 e = .unmet ↔ gap check_314e16b7b217_35 e :=
  gap_iff check_314e16b7b217_35 e
example : tests check_314e16b7b217_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第四条（节选）　开发区的建设和发展应当遵循统一规划、产业集聚、资源节约、环境友好、管理高效的原则。
并列原则核对
-/
def check_0a3fa4418af9_4 : Rule := ⟨.principles, "开发区的建设和发展", "遵循", "统一规划", ["产业集聚", "资源节约", "环境友好", "管理高效"]⟩
theorem rule_0a3fa4418af9_4 (e : Evidence) :
    review check_0a3fa4418af9_4 e = .unmet ↔ gap check_0a3fa4418af9_4 e :=
  gap_iff check_0a3fa4418af9_4 e
example : tests check_0a3fa4418af9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十六条（节选）　开发区建设应当符合省国民经济和社会发展规划要求，
规划方案核对
-/
def check_0a3fa4418af9_16 : Rule := ⟨.planning, "开发区建设", "符合", "省国民经济和社会发展规划要求", []⟩
theorem rule_0a3fa4418af9_16 (e : Evidence) :
    review check_0a3fa4418af9_16 e = .unmet ↔ gap check_0a3fa4418af9_16 e :=
  gap_iff check_0a3fa4418af9_16 e
example : tests check_0a3fa4418af9_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第二十三条（节选）　开发区建设项目应当执行国家和省规定的投资强度、容积率、产出效益和资源消耗控制等标准，
标准规范核对
-/
def check_0a3fa4418af9_23 : Rule := ⟨.technical, "开发区建设项目", "执行", "国家和省规定的投资强度、容积率、产出效益和资源消耗控制等标准", []⟩
theorem rule_0a3fa4418af9_23 (e : Evidence) :
    review check_0a3fa4418af9_23 e = .unmet ↔ gap check_0a3fa4418af9_23 e :=
  gap_iff check_0a3fa4418af9_23 e
example : tests check_0a3fa4418af9_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第三条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_d6c709412b76_3 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_d6c709412b76_3 (e : Evidence) :
    review check_d6c709412b76_3 e = .unmet ↔ gap check_d6c709412b76_3 e :=
  gap_iff check_d6c709412b76_3 e
example : tests check_d6c709412b76_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十三条（节选）　慈善组织招募志愿者参与慈善服务，应当遵守志愿服务法律、法规、规章关于服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险购买等规定，
规定要求核对
-/
def check_d6c709412b76_23 : Rule := ⟨.provisions, "慈善组织招募志愿者参与慈善服务，", "遵守", "志愿服务法律、法规、规章关于服务信息公示、服务协议签订、意外风险告知、志愿者实名登记、志愿服务记录、专门技能培训、人身意外伤害保险购买等规定", []⟩
theorem rule_d6c709412b76_23 (e : Evidence) :
    review check_d6c709412b76_23 e = .unmet ↔ gap check_d6c709412b76_23 e :=
  gap_iff check_d6c709412b76_23 e
example : tests check_d6c709412b76_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四条（节选）　政务服务应当遵循依法诚信、公开公正、廉洁规范、便民高效的原则。
并列原则核对
-/
def check_8c04426c8c57_4 : Rule := ⟨.principles, "政务服务", "遵循", "依法诚信", ["公开公正", "廉洁规范", "便民高效"]⟩
theorem rule_8c04426c8c57_4 (e : Evidence) :
    review check_8c04426c8c57_4 e = .unmet ↔ gap check_8c04426c8c57_4 e :=
  gap_iff check_8c04426c8c57_4 e
example : tests check_8c04426c8c57_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十三条（节选）　政务服务档案的归档整理、保存利用、移交接收等应当符合档案管理有关法律、法规的规定。
规定要求核对
-/
def check_8c04426c8c57_33 : Rule := ⟨.provisions, "政务服务档案的归档整理、保存利用、移交接收等", "符合", "档案管理有关法律、法规的规定", []⟩
theorem rule_8c04426c8c57_33 (e : Evidence) :
    review check_8c04426c8c57_33 e = .unmet ↔ gap check_8c04426c8c57_33 e :=
  gap_iff check_8c04426c8c57_33 e
example : tests check_8c04426c8c57_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第二十一条（节选）　政府数据开放应当坚持需求导向、有序开放、平等利用、确保安全的原则，
并列原则核对
-/
def check_edf5d9e01731_21 : Rule := ⟨.principles, "政府数据开放", "坚持", "需求导向", ["有序开放", "平等利用", "确保安全"]⟩
theorem rule_edf5d9e01731_21 (e : Evidence) :
    review check_edf5d9e01731_21 e = .unmet ↔ gap check_edf5d9e01731_21 e :=
  gap_iff check_edf5d9e01731_21 e
example : tests check_edf5d9e01731_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十条（节选）　政府数据开发利用应当遵循合法、正当、安全的原则，
并列原则核对
-/
def check_edf5d9e01731_30 : Rule := ⟨.principles, "政府数据开发利用", "遵循", "合法", ["正当", "安全"]⟩
theorem rule_edf5d9e01731_30 (e : Evidence) :
    review check_edf5d9e01731_30 e = .unmet ↔ gap check_edf5d9e01731_30 e :=
  gap_iff check_edf5d9e01731_30 e
example : tests check_edf5d9e01731_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十条（节选）　广告主、广告经营者和广告发布者应当遵守广告管理规定，
规定要求核对
-/
def check_0b7bbd2bd614_20 : Rule := ⟨.provisions, "广告主、广告经营者和广告发布者", "遵守", "广告管理规定", []⟩
theorem rule_0b7bbd2bd614_20 (e : Evidence) :
    review check_0b7bbd2bd614_20 e = .unmet ↔ gap check_0b7bbd2bd614_20 e :=
  gap_iff check_0b7bbd2bd614_20 e
example : tests check_0b7bbd2bd614_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第二十八条（节选）　邮政、快递业务经营者应当遵守邮政、快递服务管理规定，
规定要求核对
-/
def check_0b7bbd2bd614_28 : Rule := ⟨.provisions, "邮政、快递业务经营者", "遵守", "邮政、快递服务管理规定", []⟩
theorem rule_0b7bbd2bd614_28 (e : Evidence) :
    review check_0b7bbd2bd614_28 e = .unmet ↔ gap check_0b7bbd2bd614_28 e :=
  gap_iff check_0b7bbd2bd614_28 e
example : tests check_0b7bbd2bd614_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十九条（节选）　向旅游者提供表演和娱乐服务应当遵守法律、法规的相关规定，
规定要求核对
-/
def check_c368abf7ef45_49 : Rule := ⟨.provisions, "向旅游者提供表演和娱乐服务", "遵守", "法律、法规的相关规定", []⟩
theorem rule_c368abf7ef45_49 (e : Evidence) :
    review check_c368abf7ef45_49 e = .unmet ↔ gap check_c368abf7ef45_49 e :=
  gap_iff check_c368abf7ef45_49 e
example : tests check_c368abf7ef45_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第五十八条（节选）　旅游客运索道、大型游乐设施、非公路旅游观光车辆、观光电梯等特种设备，应当符合国家关于特种设备安全管理的相关规定。
规定要求核对
-/
def check_c368abf7ef45_58 : Rule := ⟨.provisions, "旅游客运索道、大型游乐设施、非公路旅游观光车辆、观光电梯等特种设备，", "符合", "国家关于特种设备安全管理的相关规定", []⟩
theorem rule_c368abf7ef45_58 (e : Evidence) :
    review check_c368abf7ef45_58 e = .unmet ↔ gap check_c368abf7ef45_58 e :=
  gap_iff check_c368abf7ef45_58 e
example : tests check_c368abf7ef45_58 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第三十条（节选）　使用微功率短距离无线电发射设备应当符合国家相关标准和技术要求，
标准规范核对
-/
def check_930d5c4b7697_30 : Rule := ⟨.technical, "使用微功率短距离无线电发射设备", "符合", "国家相关标准和技术要求", []⟩
theorem rule_930d5c4b7697_30 (e : Evidence) :
    review check_930d5c4b7697_30 e = .unmet ↔ gap check_930d5c4b7697_30 e :=
  gap_iff check_930d5c4b7697_30 e
example : tests check_930d5c4b7697_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第二十二条（节选）　票箱应当符合安全、保密的要求，
规定要求核对
-/
def check_62ffca8ef43f_22 : Rule := ⟨.provisions, "票箱", "符合", "安全、保密的要求", []⟩
theorem rule_62ffca8ef43f_22 (e : Evidence) :
    review check_62ffca8ef43f_22 e = .unmet ↔ gap check_62ffca8ef43f_22 e :=
  gap_iff check_62ffca8ef43f_22 e
example : tests check_62ffca8ef43f_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三十四条（节选）　公布档案应当遵守有关法律、行政法规的规定，
规定要求核对
-/
def check_97a7792f7b11_34 : Rule := ⟨.provisions, "公布档案", "遵守", "有关法律、行政法规的规定", []⟩
theorem rule_97a7792f7b11_34 (e : Evidence) :
    review check_97a7792f7b11_34 e = .unmet ↔ gap check_97a7792f7b11_34 e :=
  gap_iff check_97a7792f7b11_34 e
example : tests check_97a7792f7b11_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十八条（节选）　场景设施需长期保留的，其建设应当符合森林公园总体规划，
规划方案核对
-/
def check_3449659e2555_28 : Rule := ⟨.planning, "场景设施需长期保留的，其建设", "符合", "森林公园总体规划", []⟩
theorem rule_3449659e2555_28 (e : Evidence) :
    review check_3449659e2555_28 e = .unmet ↔ gap check_3449659e2555_28 e :=
  gap_iff check_3449659e2555_28 e
example : tests check_3449659e2555_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第二十四条（节选）　医疗保健机构依照《母婴保健法》开展婚前医学检查、遗传病诊断、产前诊断、接生以及母婴保健工作范围内的结扎手术和终止妊娠手术，应当符合国务院卫生健康主管部门规定的条件和技术标准，
标准规范核对
-/
def check_2cdefc8ea881_24 : Rule := ⟨.technical, "医疗保健机构依照《母婴保健法》开展婚前医学检查、遗传病诊断、产前诊断、接生以及母婴保健工作范围内的结扎手术和终止妊娠手术，", "符合", "国务院卫生健康主管部门规定的条件和技术标准", []⟩
theorem rule_2cdefc8ea881_24 (e : Evidence) :
    review check_2cdefc8ea881_24 e = .unmet ↔ gap check_2cdefc8ea881_24 e :=
  gap_iff check_2cdefc8ea881_24 e
example : tests check_2cdefc8ea881_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三条（节选）　民用建筑节能应当遵循因地制宜、统筹规划、科学合理、经济适用、安全可靠的原则。
并列原则核对
-/
def check_0149c14be79d_3 : Rule := ⟨.principles, "民用建筑节能", "遵循", "因地制宜", ["统筹规划", "科学合理", "经济适用", "安全可靠"]⟩
theorem rule_0149c14be79d_3 (e : Evidence) :
    review check_0149c14be79d_3 e = .unmet ↔ gap check_0149c14be79d_3 e :=
  gap_iff check_0149c14be79d_3 e
example : tests check_0149c14be79d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第二十八条（节选）　使用空调采暖、制冷的公共建筑，其室内空调温度设置应当执行国家室内温度控制标准。
标准规范核对
-/
def check_0149c14be79d_28 : Rule := ⟨.technical, "使用空调采暖、制冷的公共建筑，其室内空调温度设置", "执行", "国家室内温度控制标准", []⟩
theorem rule_0149c14be79d_28 (e : Evidence) :
    review check_0149c14be79d_28 e = .unmet ↔ gap check_0149c14be79d_28 e :=
  gap_iff check_0149c14be79d_28 e
example : tests check_0149c14be79d_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十一条（节选）　政府投资的国家机关、学校、医院、博物馆、科技馆、体育馆等建筑和保障性住房、城市综合体、大型公共建筑，应当执行绿色建筑标准。
标准规范核对
-/
def check_0149c14be79d_31 : Rule := ⟨.technical, "政府投资的国家机关、学校、医院、博物馆、科技馆、体育馆等建筑和保障性住房、城市综合体、大型公共建筑，", "执行", "绿色建筑标准", []⟩
theorem rule_0149c14be79d_31 (e : Evidence) :
    review check_0149c14be79d_31 e = .unmet ↔ gap check_0149c14be79d_31 e :=
  gap_iff check_0149c14be79d_31 e
example : tests check_0149c14be79d_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五条（节选）　机场管理应当遵循安全第一、服务优质、运营高效、行为规范的原则。
并列原则核对
-/
def check_c16980c9bd82_5 : Rule := ⟨.principles, "机场管理", "遵循", "安全第一", ["服务优质", "运营高效", "行为规范"]⟩
theorem rule_c16980c9bd82_5 (e : Evidence) :
    review check_c16980c9bd82_5 e = .unmet ↔ gap check_c16980c9bd82_5 e :=
  gap_iff check_c16980c9bd82_5 e
example : tests check_c16980c9bd82_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第七条（节选）　机场总体规划和控制性详细规划应当符合国家有关机场净空保护、电磁环境管理、噪声控制和飞行安全的技术规范要求。
规定要求核对
-/
def check_c16980c9bd82_7 : Rule := ⟨.provisions, "机场总体规划和控制性详细规划", "符合", "国家有关机场净空保护、电磁环境管理、噪声控制和飞行安全的技术规范要求", []⟩
theorem rule_c16980c9bd82_7 (e : Evidence) :
    review check_c16980c9bd82_7 e = .unmet ↔ gap check_c16980c9bd82_7 e :=
  gap_iff check_c16980c9bd82_7 e
example : tests check_c16980c9bd82_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十一条（节选）　机场地区及周边的建设活动应当遵守国家有关规定，
规定要求核对
-/
def check_c16980c9bd82_11 : Rule := ⟨.provisions, "机场地区及周边的建设活动", "遵守", "国家有关规定", []⟩
theorem rule_c16980c9bd82_11 (e : Evidence) :
    review check_c16980c9bd82_11 e = .unmet ↔ gap check_c16980c9bd82_11 e :=
  gap_iff check_c16980c9bd82_11 e
example : tests check_c16980c9bd82_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第十五条（节选）　机场专用设备应当符合国家规定的标准和相关技术规范，
标准规范核对
-/
def check_c16980c9bd82_15 : Rule := ⟨.technical, "机场专用设备", "符合", "国家规定的标准和相关技术规范", []⟩
theorem rule_c16980c9bd82_15 (e : Evidence) :
    review check_c16980c9bd82_15 e = .unmet ↔ gap check_c16980c9bd82_15 e :=
  gap_iff check_c16980c9bd82_15 e
example : tests check_c16980c9bd82_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第二十八条（节选）　机场运营主体、航空运输企业以及其他驻场单位应当遵守机场地区公共秩序和场容管理规范，
标准规范核对
-/
def check_c16980c9bd82_28 : Rule := ⟨.technical, "机场运营主体、航空运输企业以及其他驻场单位", "遵守", "机场地区公共秩序和场容管理规范", []⟩
theorem rule_c16980c9bd82_28 (e : Evidence) :
    review check_c16980c9bd82_28 e = .unmet ↔ gap check_c16980c9bd82_28 e :=
  gap_iff check_c16980c9bd82_28 e
example : tests check_c16980c9bd82_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十条（节选）　在机场地区设置广告设施，应当符合机场管理机构编制的广告设置规划，
规划方案核对
-/
def check_c16980c9bd82_40 : Rule := ⟨.planning, "在机场地区设置广告设施，", "符合", "机场管理机构编制的广告设置规划", []⟩
theorem rule_c16980c9bd82_40 (e : Evidence) :
    review check_c16980c9bd82_40 e = .unmet ↔ gap check_c16980c9bd82_40 e :=
  gap_iff check_c16980c9bd82_40 e
example : tests check_c16980c9bd82_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十七条（节选）　民营经济组织从事生产经营活动应当遵守劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律法规；
规定要求核对
-/
def check_8717252db81a_37 : Rule := ⟨.provisions, "民营经济组织从事生产经营活动", "遵守", "劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律法规", []⟩
theorem rule_8717252db81a_37 (e : Evidence) :
    review check_8717252db81a_37 e = .unmet ↔ gap check_8717252db81a_37 e :=
  gap_iff check_8717252db81a_37 e
example : tests check_8717252db81a_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第十三条（节选）　气候资源开发利用应当遵循合理开发、综合利用、趋利避害的原则，
并列原则核对
-/
def check_d084b077a4f8_13 : Rule := ⟨.principles, "气候资源开发利用", "遵循", "合理开发", ["综合利用", "趋利避害"]⟩
theorem rule_d084b077a4f8_13 (e : Evidence) :
    review check_d084b077a4f8_13 e = .unmet ↔ gap check_d084b077a4f8_13 e :=
  gap_iff check_d084b077a4f8_13 e
example : tests check_d084b077a4f8_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第二十五条（节选）　设置饮用水取水口应当符合饮用水水源保护区管理要求和饮用水水质强制标准。
标准规范核对
-/
def check_065fd24002b8_25 : Rule := ⟨.technical, "设置饮用水取水口", "符合", "饮用水水源保护区管理要求和饮用水水质强制标准", []⟩
theorem rule_065fd24002b8_25 (e : Evidence) :
    review check_065fd24002b8_25 e = .unmet ↔ gap check_065fd24002b8_25 e :=
  gap_iff check_065fd24002b8_25 e
example : tests check_065fd24002b8_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第三条（节选）　水路交通发展应当遵循科学规划、绿色发展、综合利用、安全畅通、便捷高效的原则，
并列原则核对
-/
def check_0b4121f8d584_3 : Rule := ⟨.principles, "水路交通发展", "遵循", "科学规划", ["绿色发展", "综合利用", "安全畅通", "便捷高效"]⟩
theorem rule_0b4121f8d584_3 (e : Evidence) :
    review check_0b4121f8d584_3 e = .unmet ↔ gap check_0b4121f8d584_3 e :=
  gap_iff check_0b4121f8d584_3 e
example : tests check_0b4121f8d584_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十七条（节选）　在河道管理范围内开展水上旅游、水上运动等活动，应当符合河道水域保护规划，
规划方案核对
-/
def check_e26f067e61cc_27 : Rule := ⟨.planning, "在河道管理范围内开展水上旅游、水上运动等活动，", "符合", "河道水域保护规划", []⟩
theorem rule_e26f067e61cc_27 (e : Evidence) :
    review check_e26f067e61cc_27 e = .unmet ↔ gap check_e26f067e61cc_27 e :=
  gap_iff check_e26f067e61cc_27 e
example : tests check_e26f067e61cc_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十五条（节选）　任何单位和个人采集、存储、处理、传输和使用地理信息，应当遵守保密法律、行政法规的规定，
规定要求核对
-/
def check_67148e06e594_35 : Rule := ⟨.provisions, "任何单位和个人采集、存储、处理、传输和使用地理信息，", "遵守", "保密法律、行政法规的规定", []⟩
theorem rule_67148e06e594_35 (e : Evidence) :
    review check_67148e06e594_35 e = .unmet ↔ gap check_67148e06e594_35 e :=
  gap_iff check_67148e06e594_35 e
example : tests check_67148e06e594_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第四十一条（节选）　本省行政区域内的卫星导航定位基准站建设应当符合国家有关标准、规范和要求。
规定要求核对
-/
def check_67148e06e594_41 : Rule := ⟨.provisions, "本省行政区域内的卫星导航定位基准站建设", "符合", "国家有关标准、规范和要求", []⟩
theorem rule_67148e06e594_41 (e : Evidence) :
    review check_67148e06e594_41 e = .unmet ↔ gap check_67148e06e594_41 e :=
  gap_iff check_67148e06e594_41 e
example : tests check_67148e06e594_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十一条（节选）　建设工程的消防设计、施工应当符合国家工程建设消防技术标准。
标准规范核对
-/
def check_662daf1c56b6_31 : Rule := ⟨.technical, "建设工程的消防设计、施工", "符合", "国家工程建设消防技术标准", []⟩
theorem rule_662daf1c56b6_31 (e : Evidence) :
    review check_662daf1c56b6_31 e = .unmet ↔ gap check_662daf1c56b6_31 e :=
  gap_iff check_662daf1c56b6_31 e
example : tests check_662daf1c56b6_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第三条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则，
并列原则核对
-/
def check_e9596a42e5c3_3 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_e9596a42e5c3_3 (e : Evidence) :
    review check_e9596a42e5c3_3 e = .unmet ↔ gap check_e9596a42e5c3_3 e :=
  gap_iff check_e9596a42e5c3_3 e
example : tests check_e9596a42e5c3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第二十条（节选）　临床用血的标签、包装、储存、运输必须符合国家规定的卫生标准和要求。
规定要求核对
-/
def check_fc22918bcd9f_20 : Rule := ⟨.provisions, "临床用血的标签、包装、储存、运输", "符合", "国家规定的卫生标准和要求", []⟩
theorem rule_fc22918bcd9f_20 (e : Evidence) :
    review check_fc22918bcd9f_20 e = .unmet ↔ gap check_fc22918bcd9f_20 e :=
  gap_iff check_fc22918bcd9f_20 e
example : tests check_fc22918bcd9f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第五条（节选）　生活饮用水和涉及生活饮用水卫生安全的产品应当符合国家规定的卫生标准、卫生规范和卫生要求。
规定要求核对
-/
def check_801b24a25628_5 : Rule := ⟨.provisions, "生活饮用水和涉及生活饮用水卫生安全的产品", "符合", "国家规定的卫生标准、卫生规范和卫生要求", []⟩
theorem rule_801b24a25628_5 (e : Evidence) :
    review check_801b24a25628_5 e = .unmet ↔ gap check_801b24a25628_5 e :=
  gap_iff check_801b24a25628_5 e
example : tests check_801b24a25628_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第三十二条（节选）　勘查、开采矿产资源，应当遵守有关生态环境保护、安全生产、职业病防治等法律、法规的规定，
规定要求核对
-/
def check_7d8b127ab40a_32 : Rule := ⟨.provisions, "勘查、开采矿产资源，", "遵守", "有关生态环境保护、安全生产、职业病防治等法律、法规的规定", []⟩
theorem rule_7d8b127ab40a_32 (e : Evidence) :
    review check_7d8b127ab40a_32 e = .unmet ↔ gap check_7d8b127ab40a_32 e :=
  gap_iff check_7d8b127ab40a_32 e
example : tests check_7d8b127ab40a_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四条（节选）　社会信用体系建设应当遵循依法实施、政府推动、社会共建、信息共享、保护权益、奖惩结合、强化应用的原则。
并列原则核对
-/
def check_12718b360098_4 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "依法实施", ["政府推动", "社会共建", "信息共享", "保护权益", "奖惩结合", "强化应用"]⟩
theorem rule_12718b360098_4 (e : Evidence) :
    review check_12718b360098_4 e = .unmet ↔ gap check_12718b360098_4 e :=
  gap_iff check_12718b360098_4 e
example : tests check_12718b360098_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第二十八条（节选）　认定严重失信行为，应当执行国家统一的标准；
标准规范核对
-/
def check_12718b360098_28 : Rule := ⟨.technical, "认定严重失信行为，", "执行", "国家统一的标准", []⟩
theorem rule_12718b360098_28 (e : Evidence) :
    review check_12718b360098_28 e = .unmet ↔ gap check_12718b360098_28 e :=
  gap_iff check_12718b360098_28 e
example : tests check_12718b360098_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十一条（节选）　国有企业的激励还应当遵守国家有关规定。
规定要求核对
-/
def check_48c96caf5639_21 : Rule := ⟨.provisions, "国有企业的激励还", "遵守", "国家有关规定", []⟩
theorem rule_48c96caf5639_21 (e : Evidence) :
    review check_48c96caf5639_21 e = .unmet ↔ gap check_48c96caf5639_21 e :=
  gap_iff check_48c96caf5639_21 e
example : tests check_48c96caf5639_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第四十三条（节选）　开展科技活动应当遵守法律法规和科技伦理规范，
规定要求核对
-/
def check_48c96caf5639_43 : Rule := ⟨.provisions, "开展科技活动", "遵守", "法律法规和科技伦理规范", []⟩
theorem rule_48c96caf5639_43 (e : Evidence) :
    review check_48c96caf5639_43 e = .unmet ↔ gap check_48c96caf5639_43 e :=
  gap_iff check_48c96caf5639_43 e
example : tests check_48c96caf5639_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十条（节选）　红色资源的修缮、修复、复制、拓印，应当遵循尊重原貌、最小干预的原则，
并列原则核对
-/
def check_de3c6091d0b1_20 : Rule := ⟨.principles, "红色资源的修缮、修复、复制、拓印，", "遵循", "尊重原貌", ["最小干预"]⟩
theorem rule_de3c6091d0b1_20 (e : Evidence) :
    review check_de3c6091d0b1_20 e = .unmet ↔ gap check_de3c6091d0b1_20 e :=
  gap_iff check_de3c6091d0b1_20 e
example : tests check_de3c6091d0b1_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第二十三条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_de3c6091d0b1_23 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_de3c6091d0b1_23 (e : Evidence) :
    review check_de3c6091d0b1_23 e = .unmet ↔ gap check_de3c6091d0b1_23 e :=
  gap_iff check_de3c6091d0b1_23 e
example : tests check_de3c6091d0b1_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十六条（节选）　茶叶衍生品的加工应当符合法律法规和相关技术标准规定。
规定要求核对
-/
def check_4d625032bfb3_26 : Rule := ⟨.provisions, "茶叶衍生品的加工", "符合", "法律法规和相关技术标准规定", []⟩
theorem rule_4d625032bfb3_26 (e : Evidence) :
    review check_4d625032bfb3_26 e = .unmet ↔ gap check_4d625032bfb3_26 e :=
  gap_iff check_4d625032bfb3_26 e
example : tests check_4d625032bfb3_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第三十一条（节选）　茶叶公用品牌授权使用者应当执行品牌管理规定。
规定要求核对
-/
def check_4d625032bfb3_31 : Rule := ⟨.provisions, "茶叶公用品牌授权使用者", "执行", "品牌管理规定", []⟩
theorem rule_4d625032bfb3_31 (e : Evidence) :
    review check_4d625032bfb3_31 e = .unmet ↔ gap check_4d625032bfb3_31 e :=
  gap_iff check_4d625032bfb3_31 e
example : tests check_4d625032bfb3_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十六条（节选）　赤水河流域资源保护与开发利用，应当遵循保护优先、适度开发的原则，
并列原则核对
-/
def check_346715be7abf_46 : Rule := ⟨.principles, "赤水河流域资源保护与开发利用，", "遵循", "保护优先", ["适度开发"]⟩
theorem rule_346715be7abf_46 (e : Evidence) :
    review check_346715be7abf_46 e = .unmet ↔ gap check_346715be7abf_46 e :=
  gap_iff check_346715be7abf_46 e
example : tests check_346715be7abf_46 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第四十七条（节选）　赤水河流域矿产资源开发利用应当符合赤水河流域保护综合规划和产业发展规划。
规划方案核对
-/
def check_346715be7abf_47 : Rule := ⟨.planning, "赤水河流域矿产资源开发利用", "符合", "赤水河流域保护综合规划和产业发展规划", []⟩
theorem rule_346715be7abf_47 (e : Evidence) :
    review check_346715be7abf_47 e = .unmet ↔ gap check_346715be7abf_47 e :=
  gap_iff check_346715be7abf_47 e
example : tests check_346715be7abf_47 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第三条（节选）　道路运输管理应当遵循公平、公正、公开、便民的原则。
并列原则核对
-/
def check_af7c70afe5e8_3 : Rule := ⟨.principles, "道路运输管理", "遵循", "公平", ["公正", "公开", "便民"]⟩
theorem rule_af7c70afe5e8_3 (e : Evidence) :
    review check_af7c70afe5e8_3 e = .unmet ↔ gap check_af7c70afe5e8_3 e :=
  gap_iff check_af7c70afe5e8_3 e
example : tests check_af7c70afe5e8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第十六条（节选）　在河道、湖泊、水库管理范围内修建建筑物、构筑物，应当符合国家规定的防洪标准和其他有关技术要求，
标准规范核对
-/
def check_a817a50ad380_16 : Rule := ⟨.technical, "在河道、湖泊、水库管理范围内修建建筑物、构筑物，", "符合", "国家规定的防洪标准和其他有关技术要求", []⟩
theorem rule_a817a50ad380_16 (e : Evidence) :
    review check_a817a50ad380_16 e = .unmet ↔ gap check_a817a50ad380_16 e :=
  gap_iff check_a817a50ad380_16 e
example : tests check_a817a50ad380_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第二十四条（节选）　风景名胜区内的各项建设应当符合风景名胜区规划。
规划方案核对
-/
def check_5398ec2875e1_24 : Rule := ⟨.planning, "风景名胜区内的各项建设", "符合", "风景名胜区规划", []⟩
theorem rule_5398ec2875e1_24 (e : Evidence) :
    review check_5398ec2875e1_24 e = .unmet ↔ gap check_5398ec2875e1_24 e :=
  gap_iff check_5398ec2875e1_24 e
example : tests check_5398ec2875e1_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第三条（节选）　加碘食盐和未加碘食盐应当符合国家食用盐标准。
标准规范核对
-/
def check_573fc46674df_3 : Rule := ⟨.technical, "加碘食盐和未加碘食盐", "符合", "国家食用盐标准", []⟩
theorem rule_573fc46674df_3 (e : Evidence) :
    review check_573fc46674df_3 e = .unmet ↔ gap check_573fc46674df_3 e :=
  gap_iff check_573fc46674df_3 e
example : tests check_573fc46674df_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵州省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c637a7976fb6
原文节选
第十一条（节选）　销售的加碘食盐碘含量应当符合本省执行的国家标准，
标准规范核对
-/
def check_573fc46674df_11 : Rule := ⟨.technical, "销售的加碘食盐碘含量", "符合", "本省执行的国家标准", []⟩
theorem rule_573fc46674df_11 (e : Evidence) :
    review check_573fc46674df_11 e = .unmet ↔ gap check_573fc46674df_11 e :=
  gap_iff check_573fc46674df_11 e
example : tests check_573fc46674df_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

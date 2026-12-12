import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十九条（节选）　村庄建筑应当符合村庄规划，
规划方案核对
-/
def check_83908b107ac3_39 : Rule := ⟨.planning, "村庄建筑", "符合", "村庄规划", []⟩
theorem rule_83908b107ac3_39 (e : Evidence) :
    review check_83908b107ac3_39 e = .unmet ↔ gap check_83908b107ac3_39 e :=
  gap_iff check_83908b107ac3_39 e
example : tests check_83908b107ac3_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三条（节选）　制定地方性法规，应当遵守法律关于设区的市立法权限和立法程序的规定。
规定要求核对
-/
def check_0d01e7fd8e81_3 : Rule := ⟨.provisions, "制定地方性法规，", "遵守", "法律关于设区的市立法权限和立法程序的规定", []⟩
theorem rule_0d01e7fd8e81_3 (e : Evidence) :
    review check_0d01e7fd8e81_3 e = .unmet ↔ gap check_0d01e7fd8e81_3 e :=
  gap_iff check_0d01e7fd8e81_3 e
example : tests check_0d01e7fd8e81_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第四十八条（节选）　建筑垃圾消纳场所和中转场所的建设应当符合国家、省的规定和技术标准。
标准规范核对
-/
def check_4142b0dcd456_48 : Rule := ⟨.technical, "建筑垃圾消纳场所和中转场所的建设", "符合", "国家、省的规定和技术标准", []⟩
theorem rule_4142b0dcd456_48 (e : Evidence) :
    review check_4142b0dcd456_48 e = .unmet ↔ gap check_4142b0dcd456_48 e :=
  gap_iff check_4142b0dcd456_48 e
example : tests check_4142b0dcd456_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第二十三条（节选）　开发、利用大运河岸线应当符合国家、省有关规定以及市大运河岸线保护利用规划，
规划方案核对
-/
def check_461c8651c8b6_23 : Rule := ⟨.planning, "开发、利用大运河岸线", "符合", "国家、省有关规定以及市大运河岸线保护利用规划", []⟩
theorem rule_461c8651c8b6_23 (e : Evidence) :
    review check_461c8651c8b6_23 e = .unmet ↔ gap check_461c8651c8b6_23 e :=
  gap_iff check_461c8651c8b6_23 e
example : tests check_461c8651c8b6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十一条（节选）　在参观游览区内设置服务项目，应当符合世界文化遗产保护规划的管理要求，
规定要求核对
-/
def check_7ab21dc29727_11 : Rule := ⟨.provisions, "在参观游览区内设置服务项目，", "符合", "世界文化遗产保护规划的管理要求", []⟩
theorem rule_7ab21dc29727_11 (e : Evidence) :
    review check_7ab21dc29727_11 e = .unmet ↔ gap check_7ab21dc29727_11 e :=
  gap_iff check_7ab21dc29727_11 e
example : tests check_7ab21dc29727_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第三条（节选）　智慧城市建设和管理应当遵循统筹规划、资源整合、政府引导、拓展应用、开放共享、惠及民生、发展产业、保障安全的原则。
并列原则核对
-/
def check_9749cb09df81_3 : Rule := ⟨.principles, "智慧城市建设和管理", "遵循", "统筹规划", ["资源整合", "政府引导", "拓展应用", "开放共享", "惠及民生", "发展产业", "保障安全"]⟩
theorem rule_9749cb09df81_3 (e : Evidence) :
    review check_9749cb09df81_3 e = .unmet ↔ gap check_9749cb09df81_3 e :=
  gap_iff check_9749cb09df81_3 e
example : tests check_9749cb09df81_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第三十五条（节选）　地下水开发、利用应当坚持总量控制、分层取水、采补平衡的原则。
并列原则核对
-/
def check_037a28b8c8f0_35 : Rule := ⟨.principles, "地下水开发、利用", "坚持", "总量控制", ["分层取水", "采补平衡"]⟩
theorem rule_037a28b8c8f0_35 (e : Evidence) :
    review check_037a28b8c8f0_35 e = .unmet ↔ gap check_037a28b8c8f0_35 e :=
  gap_iff check_037a28b8c8f0_35 e
example : tests check_037a28b8c8f0_35 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十七条（节选）　在河道管理范围内建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，应当符合国家规定的防洪标准和其他有关的技术要求，
标准规范核对
-/
def check_e4bb4907277a_17 : Rule := ⟨.technical, "在河道管理范围内建设桥梁、码头和其他拦河、跨河、临河建筑物、构筑物，铺设跨河管道、电缆，", "符合", "国家规定的防洪标准和其他有关的技术要求", []⟩
theorem rule_e4bb4907277a_17 (e : Evidence) :
    review check_e4bb4907277a_17 e = .unmet ↔ gap check_e4bb4907277a_17 e :=
  gap_iff check_e4bb4907277a_17 e
example : tests check_e4bb4907277a_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十五条（节选）　泗河堤顶路（桥）行驶的车辆，应当遵守交通运输管理和环境保护的相关规定。
规定要求核对
-/
def check_e4bb4907277a_25 : Rule := ⟨.provisions, "泗河堤顶路（桥）行驶的车辆，", "遵守", "交通运输管理和环境保护的相关规定", []⟩
theorem rule_e4bb4907277a_25 (e : Evidence) :
    review check_e4bb4907277a_25 e = .unmet ↔ gap check_e4bb4907277a_25 e :=
  gap_iff check_e4bb4907277a_25 e
example : tests check_e4bb4907277a_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十七条（节选）　总体规划范围内植树造林和建设绿地应当符合总体规划和专项规划，
规划方案核对
-/
def check_e4bb4907277a_27 : Rule := ⟨.planning, "总体规划范围内植树造林和建设绿地", "符合", "总体规划和专项规划", []⟩
theorem rule_e4bb4907277a_27 (e : Evidence) :
    review check_e4bb4907277a_27 e = .unmet ↔ gap check_e4bb4907277a_27 e :=
  gap_iff check_e4bb4907277a_27 e
example : tests check_e4bb4907277a_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第二十七条（节选）　居民住宅区规划、建设电动车辆集中充电设施，应当符合消防、用电等安全技术标准。
标准规范核对
-/
def check_63a70e1be7d2_27 : Rule := ⟨.technical, "居民住宅区规划、建设电动车辆集中充电设施，", "符合", "消防、用电等安全技术标准", []⟩
theorem rule_63a70e1be7d2_27 (e : Evidence) :
    review check_63a70e1be7d2_27 e = .unmet ↔ gap check_63a70e1be7d2_27 e :=
  gap_iff check_63a70e1be7d2_27 e
example : tests check_63a70e1be7d2_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
原文节选
第三十条（节选）　用于出租的房屋应当符合消防安全要求。
规定要求核对
-/
def check_63a70e1be7d2_30 : Rule := ⟨.provisions, "用于出租的房屋", "符合", "消防安全要求", []⟩
theorem rule_63a70e1be7d2_30 (e : Evidence) :
    review check_63a70e1be7d2_30 e = .unmet ↔ gap check_63a70e1be7d2_30 e :=
  gap_iff check_63a70e1be7d2_30 e
example : tests check_63a70e1be7d2_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2
原文节选
第四条（节选）　湿地保护工作应当遵循保护优先、严格管理、系统治理、科学修复、合理利用、可持续发展的原则，
并列原则核对
-/
def check_868d250f2187_4 : Rule := ⟨.principles, "湿地保护工作", "遵循", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用", "可持续发展"]⟩
theorem rule_868d250f2187_4 (e : Evidence) :
    review check_868d250f2187_4 e = .unmet ↔ gap check_868d250f2187_4 e :=
  gap_iff check_868d250f2187_4 e
example : tests check_868d250f2187_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《济宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210
原文节选
第三十二条（节选）　业主共有部分、共用设施设备经营收益，业主大会、业主委员会工作经费等资金的管理应当符合财务管理制度。
规定要求核对
-/
def check_c8b7975faa86_32 : Rule := ⟨.provisions, "业主共有部分、共用设施设备经营收益，业主大会、业主委员会工作经费等资金的管理", "符合", "财务管理制度", []⟩
theorem rule_c8b7975faa86_32 (e : Evidence) :
    review check_c8b7975faa86_32 e = .unmet ↔ gap check_c8b7975faa86_32 e :=
  gap_iff check_c8b7975faa86_32 e
example : tests check_c8b7975faa86_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第七条（节选）　既有住宅加装电梯应当符合规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定。
规定要求核对
-/
def check_a42c22527636_7 : Rule := ⟨.provisions, "既有住宅加装电梯", "符合", "规划、建设、安全、消防等方面的法律、法规以及技术规范、标准的规定", []⟩
theorem rule_a42c22527636_7 (e : Evidence) :
    review check_a42c22527636_7 e = .unmet ↔ gap check_a42c22527636_7 e :=
  gap_iff check_a42c22527636_7 e
example : tests check_a42c22527636_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

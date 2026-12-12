import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第二十七条（节选）　再生资源利用产品的生产、销售，应当符合安全生产、卫生、质量等有关法律、法规的规定。
符合要求核对
-/
def check_66861cdfde92_27 : Rule := ⟨"再生资源利用产品的生产、销售，", none, .matchRule, "安全生产、卫生、质量等有关法律、法规的规定",
    "安全生产、卫生、质量等有关法律、法规的规定", [], none⟩
theorem rule_66861cdfde92_27 (e : Evidence) :
    review check_66861cdfde92_27 e = .unmet ↔ gap check_66861cdfde92_27 e :=
  gap_iff check_66861cdfde92_27 e
example : tests check_66861cdfde92_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第七十一条（节选）　制定、修改、废止和解释地方性法规应当符合立法技术规范要求。
符合要求核对
-/
def check_cbc36c1f145c_71 : Rule := ⟨"制定、修改、废止和解释地方性法规", none, .matchRule, "立法技术规范要求",
    "立法技术规范要求", [], none⟩
theorem rule_cbc36c1f145c_71 (e : Evidence) :
    review check_cbc36c1f145c_71 e = .unmet ↔ gap check_cbc36c1f145c_71 e :=
  gap_iff check_cbc36c1f145c_71 e
example : tests check_cbc36c1f145c_71 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第二条（节选）　本市城乡规划的制定、实施、修改、监督检查以及规划区内的城乡建设活动，应当遵守本条例。
遵守执行核对
-/
def check_3b41a35a9a30_2 : Rule := ⟨"本市城乡规划的制定、实施、修改、监督检查以及规划区内的城乡建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3b41a35a9a30_2 (e : Evidence) :
    review check_3b41a35a9a30_2 e = .unmet ↔ gap check_3b41a35a9a30_2 e :=
  gap_iff check_3b41a35a9a30_2 e
example : tests check_3b41a35a9a30_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十二条（节选）　绿地地下空间开发利用应当符合城市绿地设计规范、公园设计规范等相关要求。
符合要求核对
-/
def check_bb6f50f8b131_22 : Rule := ⟨"绿地地下空间开发利用", none, .matchRule, "城市绿地设计规范、公园设计规范等相关要求",
    "城市绿地设计规范、公园设计规范等相关要求", [], none⟩
theorem rule_bb6f50f8b131_22 (e : Evidence) :
    review check_bb6f50f8b131_22 e = .unmet ↔ gap check_bb6f50f8b131_22 e :=
  gap_iff check_bb6f50f8b131_22 e
example : tests check_bb6f50f8b131_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十八条（节选）　从事新区开发、旧区改建和住宅小区开发建设的单位，以及机场、码头、车站、公园、广场、景点、体育娱乐场所、商饮等公共设施、场所的经营管理单位，应当按照城市环境卫生设施设置标准配套建设环卫设施。
依规办理核对
-/
def check_2f130a0cf90e_38 : Rule := ⟨"从事新区开发、旧区改建和住宅小区开发建设的单位，以及机场、码头、车站、公园、广场、景点、体育娱乐场所、商饮等公共设施、场所的经营管理单位，", none, .applyRule, "城市环境卫生设施设置标准",
    "城市环境卫生设施设置标准", [], some "配套建设环卫设施"⟩
theorem rule_2f130a0cf90e_38 (e : Evidence) :
    review check_2f130a0cf90e_38 e = .unmet ↔ gap check_2f130a0cf90e_38 e :=
  gap_iff check_2f130a0cf90e_38 e
example : tests check_2f130a0cf90e_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128070b0248cd
原文节选
第三条（节选）　凡在城市规划区内从事城市排水管理和建设、维护、使用城市排水设施的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_e391dbe112de_3 : Rule := ⟨"凡在城市规划区内从事城市排水管理和建设、维护、使用城市排水设施的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e391dbe112de_3 (e : Evidence) :
    review check_e391dbe112de_3 e = .unmet ↔ gap check_e391dbe112de_3 e :=
  gap_iff check_e391dbe112de_3 e
example : tests check_e391dbe112de_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市城市社区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847a01bb3c2e68
原文节选
第四条（节选）　城市社区建设应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_d4a0d6f40023_4 : Rule := ⟨"城市社区建设", none, .principle, "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_d4a0d6f40023_4 (e : Evidence) :
    review check_d4a0d6f40023_4 e = .unmet ↔ gap check_d4a0d6f40023_4 e :=
  gap_iff check_d4a0d6f40023_4 e
example : tests check_d4a0d6f40023_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第三条（节选）　在本市行政区域内从事工业热力的规划、建设、生产、经营、管理和使用活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_e37fe7aefd50_3 : Rule := ⟨"在本市行政区域内从事工业热力的规划、建设、生产、经营、管理和使用活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e37fe7aefd50_3 (e : Evidence) :
    review check_e37fe7aefd50_3 e = .unmet ↔ gap check_e37fe7aefd50_3 e :=
  gap_iff check_e37fe7aefd50_3 e
example : tests check_e37fe7aefd50_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十条（节选）　政务部门新建政务信息化项目应当符合共享开放要求。
符合要求核对
-/
def check_b0fc2a046ba2_10 : Rule := ⟨"政务部门新建政务信息化项目", none, .matchRule, "共享开放要求",
    "共享开放要求", [], none⟩
theorem rule_b0fc2a046ba2_10 (e : Evidence) :
    review check_b0fc2a046ba2_10 e = .unmet ↔ gap check_b0fc2a046ba2_10 e :=
  gap_iff check_b0fc2a046ba2_10 e
example : tests check_b0fc2a046ba2_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二条（节选）　在本市行政区域内从事民用建筑供热规划、建设、经营、管理活动和用热活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_8bc4ec1029c8_2 : Rule := ⟨"在本市行政区域内从事民用建筑供热规划、建设、经营、管理活动和用热活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_8bc4ec1029c8_2 (e : Evidence) :
    review check_8bc4ec1029c8_2 e = .unmet ↔ gap check_8bc4ec1029c8_2 e :=
  gap_iff check_8bc4ec1029c8_2 e
example : tests check_8bc4ec1029c8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第四条（节选）　供热用热管理应当遵循统一规划、属地管理、保障安全、公共利益优先、节能环保、集中供热为主、优化资源配置、积极利用清洁能源的原则。
原则适用核对
-/
def check_8bc4ec1029c8_4 : Rule := ⟨"供热用热管理", none, .principle, "统一规划、属地管理、保障安全、公共利益优先、节能环保、集中供热为主、优化资源配置、积极利用清洁能源的原则",
    "统一规划、属地管理、保障安全、公共利益优先、节能环保、集中供热为主、优化资源配置、积极利用清洁能源的原则", [], none⟩
theorem rule_8bc4ec1029c8_4 (e : Evidence) :
    review check_8bc4ec1029c8_4 e = .unmet ↔ gap check_8bc4ec1029c8_4 e :=
  gap_iff check_8bc4ec1029c8_4 e
example : tests check_8bc4ec1029c8_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第十六条（节选）　供热单位应当按照国家有关规定提取供热设施折旧费。
依规办理核对
-/
def check_8bc4ec1029c8_16 : Rule := ⟨"供热单位", none, .applyRule, "国家有关规定",
    "国家有关规定", [], some "提取供热设施折旧费"⟩
theorem rule_8bc4ec1029c8_16 (e : Evidence) :
    review check_8bc4ec1029c8_16 e = .unmet ↔ gap check_8bc4ec1029c8_16 e :=
  gap_iff check_8bc4ec1029c8_16 e
example : tests check_8bc4ec1029c8_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feac813fdc
原文节选
第二十一条（节选）　建筑工程采暖供热系统应当符合民用建筑节能标准的要求。
符合要求核对
-/
def check_55810b30d087_21 : Rule := ⟨"建筑工程采暖供热系统", none, .matchRule, "民用建筑节能标准的要求",
    "民用建筑节能标准的要求", [], none⟩
theorem rule_55810b30d087_21 (e : Evidence) :
    review check_55810b30d087_21 e = .unmet ↔ gap check_55810b30d087_21 e :=
  gap_iff check_55810b30d087_21 e
example : tests check_55810b30d087_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第十四条（节选）　水污染防治设施应当符合经批准或者备案的环境影响评价文件的要求。
符合要求核对
-/
def check_f52b376657da_14 : Rule := ⟨"水污染防治设施", none, .matchRule, "经批准或者备案的环境影响评价文件的要求",
    "经批准或者备案的环境影响评价文件的要求", [], none⟩
theorem rule_f52b376657da_14 (e : Evidence) :
    review check_f52b376657da_14 e = .unmet ↔ gap check_f52b376657da_14 e :=
  gap_iff check_f52b376657da_14 e
example : tests check_f52b376657da_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第四条（节选）　海绵城市建设管理应当坚持生态为本、自然循环、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_a94f6905ce35_4 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、因地制宜、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_a94f6905ce35_4 (e : Evidence) :
    review check_a94f6905ce35_4 e = .unmet ↔ gap check_a94f6905ce35_4 e :=
  gap_iff check_a94f6905ce35_4 e
example : tests check_a94f6905ce35_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第十一条（节选）　单位和居民小区应当按照有关标准，配备生活垃圾收集设施；
依规办理核对
-/
def check_06c0477e609c_11 : Rule := ⟨"单位和居民小区", none, .applyRule, "有关标准",
    "有关标准", [], some "配备生活垃圾收集设施"⟩
theorem rule_06c0477e609c_11 (e : Evidence) :
    review check_06c0477e609c_11 e = .unmet ↔ gap check_06c0477e609c_11 e :=
  gap_iff check_06c0477e609c_11 e
example : tests check_06c0477e609c_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dc04499c0861
原文节选
第四条（节选）　电梯安全工作应当坚持安全第一、预防为主、为民服务、多元共治的原则。
原则适用核对
-/
def check_14b30ad9922a_4 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、为民服务、多元共治的原则",
    "安全第一、预防为主、为民服务、多元共治的原则", [], none⟩
theorem rule_14b30ad9922a_4 (e : Evidence) :
    review check_14b30ad9922a_4 e = .unmet ↔ gap check_14b30ad9922a_4 e :=
  gap_iff check_14b30ad9922a_4 e
example : tests check_14b30ad9922a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十条（节选）　商业、服务业企业应当结合商品销售和服务项目开展科普工作。
结合因素核对
-/
def check_8911e70accc4_20 : Rule := ⟨"商业、服务业企业", none, .consider, "商品销售和服务项目",
    "商品销售和服务项目", [], some "开展科普工作"⟩
theorem rule_8911e70accc4_20 (e : Evidence) :
    review check_8911e70accc4_20 e = .unmet ↔ gap check_8911e70accc4_20 e :=
  gap_iff check_8911e70accc4_20 e
example : tests check_8911e70accc4_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

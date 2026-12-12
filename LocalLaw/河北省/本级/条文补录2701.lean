import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第四十三条（节选）　塞罕坝机械林场外围公路应当与塞罕坝机械林场内道路相协调。
协调关系核对
-/
def check_53829ec33b70_43 : Rule := ⟨"塞罕坝机械林场外围公路", .relation, "与", "塞罕坝机械林场内道路", "相协调"⟩
theorem rule_53829ec33b70_43 (e : Evidence) :
    review check_53829ec33b70_43 e = .met ↔ fulfilled check_53829ec33b70_43 e :=
  met_iff check_53829ec33b70_43 e
example : tests check_53829ec33b70_43 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三条（节选）　承德避暑山庄及周围寺庙的保护和管理，应当与保护历史文化名城相结合，
结合关系核对
-/
def check_110a8015eabd_3 : Rule := ⟨"承德避暑山庄及周围寺庙的保护和管理，", .relation, "与", "保护历史文化名城", "相结合"⟩
theorem rule_110a8015eabd_3 (e : Evidence) :
    review check_110a8015eabd_3 e = .met ↔ fulfilled check_110a8015eabd_3 e :=
  met_iff check_110a8015eabd_3 e
example : tests check_110a8015eabd_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第十三条（节选）　乡村振兴规划的编制，应当与国土空间规划相衔接，
衔接关系核对
-/
def check_8d090338a9f8_13 : Rule := ⟨"乡村振兴规划的编制，", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_8d090338a9f8_13 (e : Evidence) :
    review check_8d090338a9f8_13 e = .met ↔ fulfilled check_8d090338a9f8_13 e :=
  met_iff check_8d090338a9f8_13 e
example : tests check_8d090338a9f8_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第八十五条（节选）　县级以上人民政府应当采取保费补贴等措施，支持保险机构适当增加保险品种，
明示途径核对
-/
def check_8d090338a9f8_85 : Rule := ⟨"县级以上人民政府", .means, "采取", "保费补贴等措施", "支持保险机构适当增加保险品种"⟩
theorem rule_8d090338a9f8_85 (e : Evidence) :
    review check_8d090338a9f8_85 e = .met ↔ fulfilled check_8d090338a9f8_85 e :=
  met_iff check_8d090338a9f8_85 e
example : tests check_8d090338a9f8_85 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第九条（节选）　乡村环境整治规划应当与乡村经济社会发展相协调，
协调关系核对
-/
def check_7b6cd4d00a7e_9 : Rule := ⟨"乡村环境整治规划", .relation, "与", "乡村经济社会发展", "相协调"⟩
theorem rule_7b6cd4d00a7e_9 (e : Evidence) :
    review check_7b6cd4d00a7e_9 e = .met ↔ fulfilled check_7b6cd4d00a7e_9 e :=
  met_iff check_7b6cd4d00a7e_9 e
example : tests check_7b6cd4d00a7e_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十二条（节选）　县级以上人民政府人力资源社会保障主管部门应当采取措施促进经营性人力资源服务机构发展，
明示途径核对
-/
def check_5e84e09d7002_32 : Rule := ⟨"县级以上人民政府人力资源社会保障主管部门", .means, "采取", "措施", "促进经营性人力资源服务机构发展"⟩
theorem rule_5e84e09d7002_32 (e : Evidence) :
    review check_5e84e09d7002_32 e = .met ↔ fulfilled check_5e84e09d7002_32 e :=
  met_iff check_5e84e09d7002_32 e
example : tests check_5e84e09d7002_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十三条（节选）　政府投资项目所需资金应当按照国家有关规定确保落实到位，
遵照依据核对
-/
def check_3689c9359565_13 : Rule := ⟨"政府投资项目所需资金", .source, "按照", "国家有关规定", "确保落实到位"⟩
theorem rule_3689c9359565_13 (e : Evidence) :
    review check_3689c9359565_13 e = .met ↔ fulfilled check_3689c9359565_13 e :=
  met_iff check_3689c9359565_13 e
example : tests check_3689c9359565_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强船舶大气污染防治的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196cec933d6c
原文节选
第十五条（节选）　在重污染天气和其他大气污染防治重点时段，监督管理部门应当采取措施加强在港船舶大气污染的监督管理工作。
明示途径核对
-/
def check_af2fb4a244c4_15 : Rule := ⟨"在重污染天气和其他大气污染防治重点时段，监督管理部门", .means, "采取", "措施", "加强在港船舶大气污染的监督管理工作"⟩
theorem rule_af2fb4a244c4_15 (e : Evidence) :
    review check_af2fb4a244c4_15 e = .met ↔ fulfilled check_af2fb4a244c4_15 e :=
  met_iff check_af2fb4a244c4_15 e
example : tests check_af2fb4a244c4_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第三十九条（节选）　未签订集体合同的应当按照当地行业性、区域性集体合同的标准执行。
遵照依据核对
-/
def check_2e375e61cdda_39 : Rule := ⟨"未签订集体合同的", .source, "按照", "当地行业性、区域性集体合同的标准", "执行"⟩
theorem rule_2e375e61cdda_39 (e : Evidence) :
    review check_2e375e61cdda_39 e = .met ↔ fulfilled check_2e375e61cdda_39 e :=
  met_iff check_2e375e61cdda_39 e
example : tests check_2e375e61cdda_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十条（节选）　行业协会商会应当依照法律法规和章程，加强内部管理和能力建设，
遵照依据核对
-/
def check_3fa898fd068d_20 : Rule := ⟨"行业协会商会", .source, "依照", "法律法规和章程", "加强内部管理和能力建设"⟩
theorem rule_3fa898fd068d_20 (e : Evidence) :
    review check_3fa898fd068d_20 e = .met ↔ fulfilled check_3fa898fd068d_20 e :=
  met_iff check_3fa898fd068d_20 e
example : tests check_3fa898fd068d_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十条（节选）　编制信息化发展规划应当按照适度前瞻、合理布局、绿色集约、开放共享的原则，科学预测本行政区域经济和社会发展需要，
遵照依据核对
-/
def check_c9b994ca9f88_10 : Rule := ⟨"编制信息化发展规划", .source, "按照", "适度前瞻、合理布局、绿色集约、开放共享的原则", "科学预测本行政区域经济和社会发展需要"⟩
theorem rule_c9b994ca9f88_10 (e : Evidence) :
    review check_c9b994ca9f88_10 e = .met ↔ fulfilled check_c9b994ca9f88_10 e :=
  met_iff check_c9b994ca9f88_10 e
example : tests check_c9b994ca9f88_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十一条（节选）　配套工程运行机构和受水区地表水厂、直供用水户应当按照国家和本省技术标准安装用水在线计量设施，
遵照依据核对
-/
def check_2d3df403292f_31 : Rule := ⟨"配套工程运行机构和受水区地表水厂、直供用水户", .source, "按照", "国家和本省技术标准", "安装用水在线计量设施"⟩
theorem rule_2d3df403292f_31 (e : Evidence) :
    review check_2d3df403292f_31 e = .met ↔ fulfilled check_2d3df403292f_31 e :=
  met_iff check_2d3df403292f_31 e
example : tests check_2d3df403292f_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十二条（节选）　实施行政处罚应当按照《中华人民共和国行政处罚法》的有关规定进行。
遵照依据核对
-/
def check_a64179e8574b_32 : Rule := ⟨"实施行政处罚", .source, "按照", "《中华人民共和国行政处罚法》的有关规定", "进行"⟩
theorem rule_a64179e8574b_32 (e : Evidence) :
    review check_a64179e8574b_32 e = .met ↔ fulfilled check_a64179e8574b_32 e :=
  met_iff check_a64179e8574b_32 e
example : tests check_a64179e8574b_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第四条（节选）　任何单位和个人都应当采取措施，减少固体废物的产生量，
明示途径核对
-/
def check_9283ed4b6456_4 : Rule := ⟨"任何单位和个人都", .means, "采取", "措施", "减少固体废物的产生量"⟩
theorem rule_9283ed4b6456_4 (e : Evidence) :
    review check_9283ed4b6456_4 e = .met ↔ fulfilled check_9283ed4b6456_4 e :=
  met_iff check_9283ed4b6456_4 e
example : tests check_9283ed4b6456_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第十一条（节选）　乡（镇）人民政府应当根据规划制定具体实施方案。
遵照依据核对
-/
def check_205d0eab00a0_11 : Rule := ⟨"乡（镇）人民政府", .source, "根据", "规划", "制定具体实施方案"⟩
theorem rule_205d0eab00a0_11 (e : Evidence) :
    review check_205d0eab00a0_11 e = .met ↔ fulfilled check_205d0eab00a0_11 e :=
  met_iff check_205d0eab00a0_11 e
example : tests check_205d0eab00a0_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四条（节选）　土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，应当采取有效措施，防止、减少土壤污染，
明示途径核对
-/
def check_81c1a6dd6b79_4 : Rule := ⟨"土地使用权人从事土地开发利用活动，企业事业单位和其他生产经营者从事生产经营活动，", .means, "采取", "有效措施", "防止、减少土壤污染"⟩
theorem rule_81c1a6dd6b79_4 (e : Evidence) :
    review check_81c1a6dd6b79_4 e = .met ↔ fulfilled check_81c1a6dd6b79_4 e :=
  met_iff check_81c1a6dd6b79_4 e
example : tests check_81c1a6dd6b79_4 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十九条（节选）　对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人应当根据规划土地用途编制修复方案，报所在地生态环境主管部门备案并实施。
遵照依据核对
-/
def check_81c1a6dd6b79_59 : Rule := ⟨"对建设用地土壤污染风险管控和修复名录中需要实施修复的地块，土壤污染责任人", .source, "根据", "规划土地用途编制修复方案", "报所在地生态环境主管部门备案并实施"⟩
theorem rule_81c1a6dd6b79_59 (e : Evidence) :
    review check_81c1a6dd6b79_59 e = .met ↔ fulfilled check_81c1a6dd6b79_59 e :=
  met_iff check_81c1a6dd6b79_59 e
example : tests check_81c1a6dd6b79_59 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第六十三条（节选）　自然资源主管部门编制土地储备、年度供应计划时，应当根据土壤环境质量状况，土壤污染风险管控、修复工程实施进度，
遵照依据核对
-/
def check_81c1a6dd6b79_63 : Rule := ⟨"自然资源主管部门编制土地储备、年度供应计划时，", .source, "根据", "土壤环境质量状况", "土壤污染风险管控、修复工程实施进度"⟩
theorem rule_81c1a6dd6b79_63 (e : Evidence) :
    review check_81c1a6dd6b79_63 e = .met ↔ fulfilled check_81c1a6dd6b79_63 e :=
  met_iff check_81c1a6dd6b79_63 e
example : tests check_81c1a6dd6b79_63 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十二条（节选）　职工学校和职工教育培训机构招生、收费和发放证书应当按照国家和省有关规定执行。
遵照依据核对
-/
def check_5979f53dbc01_12 : Rule := ⟨"职工学校和职工教育培训机构招生、收费和发放证书", .source, "按照", "国家和省有关规定", "执行"⟩
theorem rule_5979f53dbc01_12 (e : Evidence) :
    review check_5979f53dbc01_12 e = .met ↔ fulfilled check_5979f53dbc01_12 e :=
  met_iff check_5979f53dbc01_12 e
example : tests check_5979f53dbc01_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第九条（节选）　地下水利用与保护规划应当与国民经济和社会发展规划、生态环境保护规划、国土空间规划、水资源综合规划、流域综合规划、流域水污染防治规划相协调。
协调关系核对
-/
def check_128de23a49b2_9 : Rule := ⟨"地下水利用与保护规划", .relation, "与", "国民经济和社会发展规划、生态环境保护规划、国土空间规划、水资源综合规划、流域综合规划、流域水污染防治规划", "相协调"⟩
theorem rule_128de23a49b2_9 (e : Evidence) :
    review check_128de23a49b2_9 e = .met ↔ fulfilled check_128de23a49b2_9 e :=
  met_iff check_128de23a49b2_9 e
example : tests check_128de23a49b2_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四条（节选）　制定地方性法规应当根据本行政区域的具体情况和实际需要，突出地方特色。
遵照依据核对
-/
def check_acb76ce5812d_4 : Rule := ⟨"制定地方性法规", .source, "根据", "本行政区域的具体情况和实际需要", "突出地方特色"⟩
theorem rule_acb76ce5812d_4 (e : Evidence) :
    review check_acb76ce5812d_4 e = .met ↔ fulfilled check_acb76ce5812d_4 e :=
  met_iff check_acb76ce5812d_4 e
example : tests check_acb76ce5812d_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十四条（节选）　立法建议项目应当采用书面形式，主要内容包括项目的名称，
明示途径核对
-/
def check_acb76ce5812d_14 : Rule := ⟨"立法建议项目", .means, "采用", "书面形式", "主要内容包括项目的名称"⟩
theorem rule_acb76ce5812d_14 (e : Evidence) :
    review check_acb76ce5812d_14 e = .met ↔ fulfilled check_acb76ce5812d_14 e :=
  met_iff check_acb76ce5812d_14 e
example : tests check_acb76ce5812d_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第八条（节选）　地方铁路发展规划应当依据本省国民经济和社会发展的需要编制，
遵照依据核对
-/
def check_7f664a7cd69b_8 : Rule := ⟨"地方铁路发展规划", .source, "依据", "本省国民经济和社会发展的需要", "编制"⟩
theorem rule_7f664a7cd69b_8 (e : Evidence) :
    review check_7f664a7cd69b_8 e = .met ↔ fulfilled check_7f664a7cd69b_8 e :=
  met_iff check_7f664a7cd69b_8 e
example : tests check_7f664a7cd69b_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十八条（节选）　开采利用地热资源，采矿权人应当根据地热资源特点，采用先进设备和工艺，
遵照依据核对
-/
def check_a3371e1abf57_18 : Rule := ⟨"开采利用地热资源，采矿权人", .source, "根据", "地热资源特点", "采用先进设备和工艺"⟩
theorem rule_a3371e1abf57_18 (e : Evidence) :
    review check_a3371e1abf57_18 e = .met ↔ fulfilled check_a3371e1abf57_18 e :=
  met_iff check_a3371e1abf57_18 e
example : tests check_a3371e1abf57_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第七条（节选）　县级以上人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会、居民委员会（社区）应当采用多种方式，加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育，
明示途径核对
-/
def check_8b9a2175b1ed_7 : Rule := ⟨"县级以上人民政府及其有关部门，乡镇人民政府、街道办事处，村民委员会、居民委员会（社区）", .means, "采用", "多种方式", "加强生活垃圾源头减量、全程分类管理、资源化利用、无害化处理的宣传教育"⟩
theorem rule_8b9a2175b1ed_7 (e : Evidence) :
    review check_8b9a2175b1ed_7 e = .met ↔ fulfilled check_8b9a2175b1ed_7 e :=
  met_iff check_8b9a2175b1ed_7 e
example : tests check_8b9a2175b1ed_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第四条（节选）　城市总体规划、镇总体规划、乡规划和村庄规划的编制，应当依据国民经济和社会发展规划，符合主体功能区规划要求，
遵照依据核对
-/
def check_0713ee63705a_4 : Rule := ⟨"城市总体规划、镇总体规划、乡规划和村庄规划的编制，", .source, "依据", "国民经济和社会发展规划", "符合主体功能区规划要求"⟩
theorem rule_0713ee63705a_4 (e : Evidence) :
    review check_0713ee63705a_4 e = .met ↔ fulfilled check_0713ee63705a_4 e :=
  met_iff check_0713ee63705a_4 e
example : tests check_0713ee63705a_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十条（节选）　编制城市地下管网综合规划，应当根据城市规划确定的人口规模、用地布局、产业布局、行业发展等需求设计相应容量的管线，
遵照依据核对
-/
def check_18369956bb4f_10 : Rule := ⟨"编制城市地下管网综合规划，", .source, "根据", "城市规划", "确定的人口规模、用地布局、产业布局、行业发展等需求设计相应容量的管线"⟩
theorem rule_18369956bb4f_10 (e : Evidence) :
    review check_18369956bb4f_10 e = .met ↔ fulfilled check_18369956bb4f_10 e :=
  met_iff check_18369956bb4f_10 e
example : tests check_18369956bb4f_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十二条（节选）　综合管廊规划区内的管线规划，应当与综合管廊建设规划相衔接。
衔接关系核对
-/
def check_18369956bb4f_32 : Rule := ⟨"综合管廊规划区内的管线规划，", .relation, "与", "综合管廊建设规划", "相衔接"⟩
theorem rule_18369956bb4f_32 (e : Evidence) :
    review check_18369956bb4f_32 e = .met ↔ fulfilled check_18369956bb4f_32 e :=
  met_iff check_18369956bb4f_32 e
example : tests check_18369956bb4f_32 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第十六条（节选）　城市夜景照明设施，应当按照规划要求建设。
遵照依据核对
-/
def check_204ded70c591_16 : Rule := ⟨"城市夜景照明设施，", .source, "按照", "规划要求", "建设"⟩
theorem rule_204ded70c591_16 (e : Evidence) :
    review check_204ded70c591_16 e = .met ↔ fulfilled check_204ded70c591_16 e :=
  met_iff check_204ded70c591_16 e
example : tests check_204ded70c591_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十四条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、消费者权益保护委员会、法学会等应当按照各自职责，参与多元化解纠纷机制建设，
遵照依据核对
-/
def check_e8c1c5396bf2_24 : Rule := ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、残疾人联合会、消费者权益保护委员会、法学会等", .source, "按照", "各自职责", "参与多元化解纠纷机制建设"⟩
theorem rule_e8c1c5396bf2_24 (e : Evidence) :
    review check_e8c1c5396bf2_24 e = .met ↔ fulfilled check_e8c1c5396bf2_24 e :=
  met_iff check_e8c1c5396bf2_24 e
example : tests check_e8c1c5396bf2_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第十七条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家和本省有关规定安装、使用、维护大气污染物排放自动监测设备，
遵照依据核对
-/
def check_72943cdb3206_17 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家和本省有关规定", "安装、使用、维护大气污染物排放自动监测设备"⟩
theorem rule_72943cdb3206_17 (e : Evidence) :
    review check_72943cdb3206_17 e = .met ↔ fulfilled check_72943cdb3206_17 e :=
  met_iff check_72943cdb3206_17 e
example : tests check_72943cdb3206_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第四十一条（节选）　大运河国家文化公园建设应当根据大运河文化遗产资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区。
遵照依据核对
-/
def check_c9a2d7f9d701_41 : Rule := ⟨"大运河国家文化公园建设", .source, "根据", "大运河文化遗产资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况", "重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区"⟩
theorem rule_c9a2d7f9d701_41 (e : Evidence) :
    review check_c9a2d7f9d701_41 e = .met ↔ fulfilled check_c9a2d7f9d701_41 e :=
  met_iff check_c9a2d7f9d701_41 e
example : tests check_c9a2d7f9d701_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第六条（节选）　见义勇为专项资金应当按照规定用途使用，
遵照依据核对
-/
def check_98777e5c8912_6 : Rule := ⟨"见义勇为专项资金", .source, "按照", "规定用途", "使用"⟩
theorem rule_98777e5c8912_6 (e : Evidence) :
    review check_98777e5c8912_6 e = .met ↔ fulfilled check_98777e5c8912_6 e :=
  met_iff check_98777e5c8912_6 e
example : tests check_98777e5c8912_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十六条（节选）　见义勇为受益人应当采取适当方式，对见义勇为行为人进行救助、帮扶和慰藉。
明示途径核对
-/
def check_98777e5c8912_36 : Rule := ⟨"见义勇为受益人", .means, "采取", "适当方式", "对见义勇为行为人进行救助、帮扶和慰藉"⟩
theorem rule_98777e5c8912_36 (e : Evidence) :
    review check_98777e5c8912_36 e = .met ↔ fulfilled check_98777e5c8912_36 e :=
  met_iff check_98777e5c8912_36 e
example : tests check_98777e5c8912_36 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第七条（节选）　各级妇女联合会应当按照法律、法规和《中华全国妇女联合会章程》的规定，代表和维护妇女权益，
遵照依据核对
-/
def check_efb3addc320f_7 : Rule := ⟨"各级妇女联合会", .source, "按照", "法律、法规和《中华全国妇女联合会章程》的规定", "代表和维护妇女权益"⟩
theorem rule_efb3addc320f_7 (e : Evidence) :
    review check_efb3addc320f_7 e = .met ↔ fulfilled check_efb3addc320f_7 e :=
  met_iff check_efb3addc320f_7 e
example : tests check_efb3addc320f_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第九十七条（节选）　有关人民政府、负有安全生产监督管理职责的部门及其工作人员应当根据安全生产的监督管理岗位职责，对照责任、权力、监管和任务清单以及监督检查计划，
遵照依据核对
-/
def check_16c5d607e5bb_97 : Rule := ⟨"有关人民政府、负有安全生产监督管理职责的部门及其工作人员", .source, "根据", "安全生产的监督管理岗位职责", "对照责任、权力、监管和任务清单以及监督检查计划"⟩
theorem rule_16c5d607e5bb_97 (e : Evidence) :
    review check_16c5d607e5bb_97 e = .met ↔ fulfilled check_16c5d607e5bb_97 e :=
  met_iff check_16c5d607e5bb_97 e
example : tests check_16c5d607e5bb_97 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十九条（节选）　以宗教活动场所为主要游览内容的景区的规划建设，应当与宗教活动场所的风格、环境相协调。
协调关系核对
-/
def check_111af4b3a8ea_29 : Rule := ⟨"以宗教活动场所为主要游览内容的景区的规划建设，", .relation, "与", "宗教活动场所的风格、环境", "相协调"⟩
theorem rule_111af4b3a8ea_29 (e : Evidence) :
    review check_111af4b3a8ea_29 e = .met ↔ fulfilled check_111af4b3a8ea_29 e :=
  met_iff check_111af4b3a8ea_29 e
example : tests check_111af4b3a8ea_29 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第四十四条（节选）　县级以上的各级人民代表大会常务委员会和乡镇的人民代表大会主席团应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_ba99343dfed8_44 : Rule := ⟨"县级以上的各级人民代表大会常务委员会和乡镇的人民代表大会主席团", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_ba99343dfed8_44 (e : Evidence) :
    review check_ba99343dfed8_44 e = .met ↔ fulfilled check_ba99343dfed8_44 e :=
  met_iff check_ba99343dfed8_44 e
example : tests check_ba99343dfed8_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第十九条（节选）　新闻单位应当通过设立专题、专栏等形式，加强对农业科技知识的宣传，
明示途径核对
-/
def check_f2771b2e03d4_19 : Rule := ⟨"新闻单位", .means, "通过", "设立专题、专栏等形式", "加强对农业科技知识的宣传"⟩
theorem rule_f2771b2e03d4_19 (e : Evidence) :
    review check_f2771b2e03d4_19 e = .met ↔ fulfilled check_f2771b2e03d4_19 e :=
  met_iff check_f2771b2e03d4_19 e
example : tests check_f2771b2e03d4_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第六十一条（节选）　撤职案应当采用书面形式，写明撤职的对象和理由，
明示途径核对
-/
def check_8d5e0ad5b425_61 : Rule := ⟨"撤职案", .means, "采用", "书面形式", "写明撤职的对象和理由"⟩
theorem rule_8d5e0ad5b425_61 (e : Evidence) :
    review check_8d5e0ad5b425_61 e = .met ↔ fulfilled check_8d5e0ad5b425_61 e :=
  met_iff check_8d5e0ad5b425_61 e
example : tests check_8d5e0ad5b425_61 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第二十二条（节选）　离休、退休、退职的归侨、侨眷职工出境定居后，应当按照国家规定每年向社会保险经办机构和原单位提供一份生存证明，其离休金、退休金、退职金照发。
遵照依据核对
-/
def check_5f2a07c0d2c5_22 : Rule := ⟨"离休、退休、退职的归侨、侨眷职工出境定居后，", .source, "按照", "国家规定每年向社会保险经办机构和原单位提供一份生存证明", "其离休金、退休金、退职金照发"⟩
theorem rule_5f2a07c0d2c5_22 (e : Evidence) :
    review check_5f2a07c0d2c5_22 e = .met ↔ fulfilled check_5f2a07c0d2c5_22 e :=
  met_iff check_5f2a07c0d2c5_22 e
example : tests check_5f2a07c0d2c5_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第八条（节选）　各类学校应当采取多种形式加强对在校学生的文物保护教育。
明示途径核对
-/
def check_b2b559d2d279_8 : Rule := ⟨"各类学校", .means, "采取", "多种形式", "加强对在校学生的文物保护教育"⟩
theorem rule_b2b559d2d279_8 (e : Evidence) :
    review check_b2b559d2d279_8 e = .met ↔ fulfilled check_b2b559d2d279_8 e :=
  met_iff check_b2b559d2d279_8 e
example : tests check_b2b559d2d279_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第十六条（节选）　各级人民政府及其有关部门，各人民团体、企业事业组织、村（居）民委员会，应当按照有关、法律法规的规定，对女性、残疾、无家庭保障和有特殊天赋、少数民族的未成年人实施特殊保护。
遵照依据核对
-/
def check_49adac10ca29_16 : Rule := ⟨"各级人民政府及其有关部门，各人民团体、企业事业组织、村（居）民委员会，", .source, "按照", "有关、法律法规的规定", "对女性、残疾、无家庭保障和有特殊天赋、少数民族的未成年人实施特殊保护"⟩
theorem rule_49adac10ca29_16 (e : Evidence) :
    review check_49adac10ca29_16 e = .met ↔ fulfilled check_49adac10ca29_16 e :=
  met_iff check_49adac10ca29_16 e
example : tests check_49adac10ca29_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十四条（节选）　水事纠纷处理应当按照有利于社会稳定和经济发展、有利于水资源的可持续利用、有利于防洪安全的原则，公平合理地协商和处理。
遵照依据核对
-/
def check_68cbbe0d7045_54 : Rule := ⟨"水事纠纷处理", .source, "按照", "有利于社会稳定和经济发展、有利于水资源的可持续利用、有利于防洪安全的原则", "公平合理地协商和处理"⟩
theorem rule_68cbbe0d7045_54 (e : Evidence) :
    review check_68cbbe0d7045_54 e = .met ↔ fulfilled check_68cbbe0d7045_54 e :=
  met_iff check_68cbbe0d7045_54 e
example : tests check_68cbbe0d7045_54 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第四十六条（节选）　建筑中介服务机构应当依照法律、法规和有关技术标准、规范的规定以及委托合同的约定，为委托人提供相应服务，
遵照依据核对
-/
def check_71241f330ea1_46 : Rule := ⟨"建筑中介服务机构", .source, "依照", "法律、法规和有关技术标准、规范的规定以及委托合同的约定", "为委托人提供相应服务"⟩
theorem rule_71241f330ea1_46 (e : Evidence) :
    review check_71241f330ea1_46 e = .met ↔ fulfilled check_71241f330ea1_46 e :=
  met_iff check_71241f330ea1_46 e
example : tests check_71241f330ea1_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十四条（节选）　景区票价应当与其规模、等级相适应，
适应关系核对
-/
def check_a2d6edecef1c_34 : Rule := ⟨"景区票价", .relation, "与", "其规模、等级", "相适应"⟩
theorem rule_a2d6edecef1c_34 (e : Evidence) :
    review check_a2d6edecef1c_34 e = .met ↔ fulfilled check_a2d6edecef1c_34 e :=
  met_iff check_a2d6edecef1c_34 e
example : tests check_a2d6edecef1c_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第十八条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用，
遵照依据核对
-/
def check_a72f1bb9e6b2_18 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_a72f1bb9e6b2_18 (e : Evidence) :
    review check_a72f1bb9e6b2_18 e = .met ↔ fulfilled check_a72f1bb9e6b2_18 e :=
  met_iff check_a72f1bb9e6b2_18 e
example : tests check_a72f1bb9e6b2_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第三十条（节选）　涉及国家秘密的档案的管理和利用，密级的变更和解密，应当依照有关保守国家秘密的法律、行政法规规定办理。
遵照依据核对
-/
def check_eba6ccc7c2d7_30 : Rule := ⟨"涉及国家秘密的档案的管理和利用，密级的变更和解密，", .source, "依照", "有关保守国家秘密的法律、行政法规规定", "办理"⟩
theorem rule_eba6ccc7c2d7_30 (e : Evidence) :
    review check_eba6ccc7c2d7_30 e = .met ↔ fulfilled check_eba6ccc7c2d7_30 e :=
  met_iff check_eba6ccc7c2d7_30 e
example : tests check_eba6ccc7c2d7_30 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十二条（节选）　机关、团体和企业、事业单位应当按照国家有关规定，为女职工孕前、孕期、产后和哺乳期保健提供必要条件。
遵照依据核对
-/
def check_78aeaaba71f9_22 : Rule := ⟨"机关、团体和企业、事业单位", .source, "按照", "国家有关规定", "为女职工孕前、孕期、产后和哺乳期保健提供必要条件"⟩
theorem rule_78aeaaba71f9_22 (e : Evidence) :
    review check_78aeaaba71f9_22 e = .met ↔ fulfilled check_78aeaaba71f9_22 e :=
  met_iff check_78aeaaba71f9_22 e
example : tests check_78aeaaba71f9_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第三十三条（节选）　对公共建筑进行节能改造，还应当按照国家有关规定安装室内温度调控装置、用电分项计量装置。
遵照依据核对
-/
def check_b8f215997880_33 : Rule := ⟨"对公共建筑进行节能改造，还", .source, "按照", "国家有关规定", "安装室内温度调控装置、用电分项计量装置"⟩
theorem rule_b8f215997880_33 (e : Evidence) :
    review check_b8f215997880_33 e = .met ↔ fulfilled check_b8f215997880_33 e :=
  met_iff check_b8f215997880_33 e
example : tests check_b8f215997880_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第二十六条（节选）　城市规划和建设应当根据气候可行性论证结果，合理利用空气污染物扩散气象条件，
遵照依据核对
-/
def check_bae668b900a5_26 : Rule := ⟨"城市规划和建设", .source, "根据", "气候可行性论证结果", "合理利用空气污染物扩散气象条件"⟩
theorem rule_bae668b900a5_26 (e : Evidence) :
    review check_bae668b900a5_26 e = .met ↔ fulfilled check_bae668b900a5_26 e :=
  met_iff check_bae668b900a5_26 e
example : tests check_bae668b900a5_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第四条（节选）　县级以上人民政府发展改革、教育、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、林业和草原、文化和旅游、应急管理、国家安全、数据管理、统计、市场监管等有关部门应当按照职责分工，做好气象探测相关工作。
遵照依据核对
-/
def check_e597296f2b7a_4 : Rule := ⟨"县级以上人民政府发展改革、教育、自然资源、生态环境、住房城乡建设、交通运输、水行政、农业农村、林业和草原、文化和旅游、应急管理、国家安全、数据管理、统计、市场监管等有关部门", .source, "按照", "职责分工", "做好气象探测相关工作"⟩
theorem rule_e597296f2b7a_4 (e : Evidence) :
    review check_e597296f2b7a_4 e = .met ↔ fulfilled check_e597296f2b7a_4 e :=
  met_iff check_e597296f2b7a_4 e
example : tests check_e597296f2b7a_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第八条（节选）　各级人民政府及其有关部门、社会团体、学校、基层群众性自治组织应当采取多种方式，广泛宣传河湖保护和治理法律法规、相关知识和先进典型，
明示途径核对
-/
def check_35e914854612_8 : Rule := ⟨"各级人民政府及其有关部门、社会团体、学校、基层群众性自治组织", .means, "采取", "多种方式", "广泛宣传河湖保护和治理法律法规、相关知识和先进典型"⟩
theorem rule_35e914854612_8 (e : Evidence) :
    review check_35e914854612_8 e = .met ↔ fulfilled check_35e914854612_8 e :=
  met_iff check_35e914854612_8 e
example : tests check_35e914854612_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十一条（节选）　报刊、广播、电视、网络媒体等应当通过多种形式开展法律援助的公益宣传，
明示途径核对
-/
def check_78fa0e06bc4f_11 : Rule := ⟨"报刊、广播、电视、网络媒体等", .means, "通过", "多种形式", "开展法律援助的公益宣传"⟩
theorem rule_78fa0e06bc4f_11 (e : Evidence) :
    review check_78fa0e06bc4f_11 e = .met ↔ fulfilled check_78fa0e06bc4f_11 e :=
  met_iff check_78fa0e06bc4f_11 e
example : tests check_78fa0e06bc4f_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第七条（节选）　负有法治宣传教育职责的部门、单位应当根据不同地区、行业、群体的法治需求，分类、分业、分众精准开展法治宣传教育，
遵照依据核对
-/
def check_413d8c4abd9b_7 : Rule := ⟨"负有法治宣传教育职责的部门、单位", .source, "根据", "不同地区、行业、群体的法治需求", "分类、分业、分众精准开展法治宣传教育"⟩
theorem rule_413d8c4abd9b_7 (e : Evidence) :
    review check_413d8c4abd9b_7 e = .met ↔ fulfilled check_413d8c4abd9b_7 e :=
  met_iff check_413d8c4abd9b_7 e
example : tests check_413d8c4abd9b_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十一条（节选）　海域使用权人应当按照批准用途，合理开发使用海域，
遵照依据核对
-/
def check_67c069c82dd8_31 : Rule := ⟨"海域使用权人", .source, "按照", "批准用途", "合理开发使用海域"⟩
theorem rule_67c069c82dd8_31 (e : Evidence) :
    review check_67c069c82dd8_31 e = .met ↔ fulfilled check_67c069c82dd8_31 e :=
  met_iff check_67c069c82dd8_31 e
example : tests check_67c069c82dd8_31 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十四条（节选）　从事海水养殖的养殖者，应当采取科学的养殖方式，减少养殖饵料对海洋环境的污染。
明示途径核对
-/
def check_67c069c82dd8_34 : Rule := ⟨"从事海水养殖的养殖者，", .means, "采取", "科学的养殖方式", "减少养殖饵料对海洋环境的污染"⟩
theorem rule_67c069c82dd8_34 (e : Evidence) :
    review check_67c069c82dd8_34 e = .met ↔ fulfilled check_67c069c82dd8_34 e :=
  met_iff check_67c069c82dd8_34 e
example : tests check_67c069c82dd8_34 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第二十七条（节选）　管道燃气经营者应当按照供气、用气合同的约定，对单位燃气用户的燃气设施承担相应的管理责任。
遵照依据核对
-/
def check_b321c6bf1871_27 : Rule := ⟨"管道燃气经营者", .source, "按照", "供气、用气合同的约定", "对单位燃气用户的燃气设施承担相应的管理责任"⟩
theorem rule_b321c6bf1871_27 (e : Evidence) :
    review check_b321c6bf1871_27 e = .met ↔ fulfilled check_b321c6bf1871_27 e :=
  met_iff check_b321c6bf1871_27 e
example : tests check_b321c6bf1871_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
原文节选
第二十六条（节选）　各部门、行业和单位应当结合各自的工作特点，有针对性地开展健康教育。
结合情形核对
-/
def check_b40629d06a8d_26 : Rule := ⟨"各部门、行业和单位", .circumstance, "结合", "各自的工作特点", "有针对性地开展健康教育"⟩
theorem rule_b40629d06a8d_26 (e : Evidence) :
    review check_b40629d06a8d_26 e = .met ↔ fulfilled check_b40629d06a8d_26 e :=
  met_iff check_b40629d06a8d_26 e
example : tests check_b40629d06a8d_26 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三十一条（节选）　县级以上人民政府应当采取措施，推进绿色矿山建设，
明示途径核对
-/
def check_11bc839b1335_31 : Rule := ⟨"县级以上人民政府", .means, "采取", "措施", "推进绿色矿山建设"⟩
theorem rule_11bc839b1335_31 (e : Evidence) :
    review check_11bc839b1335_31 e = .met ↔ fulfilled check_11bc839b1335_31 e :=
  met_iff check_11bc839b1335_31 e
example : tests check_11bc839b1335_31 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第三十五条（节选）　参与电力市场交易的经营主体应当按照电力市场信息披露要求，真实、准确、完整、及时披露有关电力市场信息。
遵照依据核对
-/
def check_7cba8fe9d43a_35 : Rule := ⟨"参与电力市场交易的经营主体", .source, "按照", "电力市场信息披露要求", "真实、准确、完整、及时披露有关电力市场信息"⟩
theorem rule_7cba8fe9d43a_35 (e : Evidence) :
    review check_7cba8fe9d43a_35 e = .met ↔ fulfilled check_7cba8fe9d43a_35 e :=
  met_iff check_7cba8fe9d43a_35 e
example : tests check_7cba8fe9d43a_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省种业条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca1396963bee
原文节选
第三条（节选）　种业发展应当按照国家种业振兴战略部署和本省种业发展规划要求，夯实种质资源基础，
遵照依据核对
-/
def check_072129e34398_3 : Rule := ⟨"种业发展", .source, "按照", "国家种业振兴战略部署和本省种业发展规划要求", "夯实种质资源基础"⟩
theorem rule_072129e34398_3 (e : Evidence) :
    review check_072129e34398_3 e = .met ↔ fulfilled check_072129e34398_3 e :=
  met_iff check_072129e34398_3 e
example : tests check_072129e34398_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十七条（节选）　使用县级以上人民政府统计机构和有关部门公布的统计资料，应当与公布的内容保持一致，
一致关系核对
-/
def check_874a5b5acecb_27 : Rule := ⟨"使用县级以上人民政府统计机构和有关部门公布的统计资料，", .relation, "与", "公布的内容", "保持一致"⟩
theorem rule_874a5b5acecb_27 (e : Evidence) :
    review check_874a5b5acecb_27 e = .met ↔ fulfilled check_874a5b5acecb_27 e :=
  met_iff check_874a5b5acecb_27 e
example : tests check_874a5b5acecb_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第十九条（节选）　新建企业应当按照有关规定和标准建设防护绿地。
遵照依据核对
-/
def check_9227b2ae6c0c_19 : Rule := ⟨"新建企业", .source, "按照", "有关规定和标准", "建设防护绿地"⟩
theorem rule_9227b2ae6c0c_19 (e : Evidence) :
    review check_9227b2ae6c0c_19 e = .met ↔ fulfilled check_9227b2ae6c0c_19 e :=
  met_iff check_9227b2ae6c0c_19 e
example : tests check_9227b2ae6c0c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第二十六条（节选）　建设工程项目应当按照规划安排绿化用地。
遵照依据核对
-/
def check_9227b2ae6c0c_26 : Rule := ⟨"建设工程项目", .source, "按照", "规划", "安排绿化用地"⟩
theorem rule_9227b2ae6c0c_26 (e : Evidence) :
    review check_9227b2ae6c0c_26 e = .met ↔ fulfilled check_9227b2ae6c0c_26 e :=
  met_iff check_9227b2ae6c0c_26 e
example : tests check_9227b2ae6c0c_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第三十条（节选）　城市绿地建设应当采取雨水花园、下凹式绿地、人工湿地等方式，增强城市海绵体功能，
明示途径核对
-/
def check_9227b2ae6c0c_30 : Rule := ⟨"城市绿地建设", .means, "采取", "雨水花园、下凹式绿地、人工湿地等方式", "增强城市海绵体功能"⟩
theorem rule_9227b2ae6c0c_30 (e : Evidence) :
    review check_9227b2ae6c0c_30 e = .met ↔ fulfilled check_9227b2ae6c0c_30 e :=
  met_iff check_9227b2ae6c0c_30 e
example : tests check_9227b2ae6c0c_30 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第四十三条（节选）　洗浴、洗车、人工滑雪场、洗涤等高耗水服务业应当采取节水措施，配备完善的节水和循环用水技术、工艺和设备。
明示途径核对
-/
def check_353a25516855_43 : Rule := ⟨"洗浴、洗车、人工滑雪场、洗涤等高耗水服务业", .means, "采取", "节水措施", "配备完善的节水和循环用水技术、工艺和设备"⟩
theorem rule_353a25516855_43 (e : Evidence) :
    review check_353a25516855_43 e = .met ↔ fulfilled check_353a25516855_43 e :=
  met_iff check_353a25516855_43 e
example : tests check_353a25516855_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第十一条（节选）　省级行政执法部门应当通过制定指导规范等方式，指导下级行政执法部门建立和实施行政裁量基准制度。
明示途径核对
-/
def check_a9b7f9daf9b9_11 : Rule := ⟨"省级行政执法部门", .means, "通过", "制定指导规范等方式", "指导下级行政执法部门建立和实施行政裁量基准制度"⟩
theorem rule_a9b7f9daf9b9_11 (e : Evidence) :
    review check_a9b7f9daf9b9_11 e = .met ↔ fulfilled check_a9b7f9daf9b9_11 e :=
  met_iff check_a9b7f9daf9b9_11 e
example : tests check_a9b7f9daf9b9_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十八条（节选）　设区的市、县级人民政府应当根据城市道路的交通流量、出行结构等因素，科学设置公共交通专用车道、优先通行信号、充电站以及配套供电设施，
遵照依据核对
-/
def check_58bf283e4050_18 : Rule := ⟨"设区的市、县级人民政府", .source, "根据", "城市道路的交通流量、出行结构等因素", "科学设置公共交通专用车道、优先通行信号、充电站以及配套供电设施"⟩
theorem rule_58bf283e4050_18 (e : Evidence) :
    review check_58bf283e4050_18 e = .met ↔ fulfilled check_58bf283e4050_18 e :=
  met_iff check_58bf283e4050_18 e
example : tests check_58bf283e4050_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十五条（节选）　长城国家文化公园建设，应当根据文物和文化资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区。
遵照依据核对
-/
def check_ef59704e481b_35 : Rule := ⟨"长城国家文化公园建设，", .source, "根据", "文物和文化资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况", "重点建设管控保护、主题展示、文旅融合、传统利用等主体功能区"⟩
theorem rule_ef59704e481b_35 (e : Evidence) :
    review check_ef59704e481b_35 e = .met ↔ fulfilled check_ef59704e481b_35 e :=
  met_iff check_ef59704e481b_35 e
example : tests check_ef59704e481b_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十二条（节选）　风景名胜区管理机构应当通过资金扶持、改善居住条件等措施，引导原住居民迁入规划确定的居住用地范围内居住。
明示途径核对
-/
def check_f177ee929501_22 : Rule := ⟨"风景名胜区管理机构", .means, "通过", "资金扶持、改善居住条件等措施", "引导原住居民迁入规划确定的居住用地范围内居住"⟩
theorem rule_f177ee929501_22 (e : Evidence) :
    review check_f177ee929501_22 e = .met ↔ fulfilled check_f177ee929501_22 e :=
  met_iff check_f177ee929501_22 e
example : tests check_f177ee929501_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第二十六条（节选）　风景名胜区内建设项目的布局、高度、体量、造型、风格、色调等应当与周围的景观相协调，
协调关系核对
-/
def check_f177ee929501_26 : Rule := ⟨"风景名胜区内建设项目的布局、高度、体量、造型、风格、色调等", .relation, "与", "周围的景观", "相协调"⟩
theorem rule_f177ee929501_26 (e : Evidence) :
    review check_f177ee929501_26 e = .met ↔ fulfilled check_f177ee929501_26 e :=
  met_iff check_f177ee929501_26 e
example : tests check_f177ee929501_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十六条（节选）　雄安新区应当按照网络化布局、智能化管理、一体化服务的要求，合理布局综合交通枢纽，
遵照依据核对
-/
def check_c3cbbfd622d8_66 : Rule := ⟨"雄安新区", .source, "按照", "网络化布局、智能化管理、一体化服务的要求", "合理布局综合交通枢纽"⟩
theorem rule_c3cbbfd622d8_66 (e : Evidence) :
    review check_c3cbbfd622d8_66 e = .met ↔ fulfilled check_c3cbbfd622d8_66 e :=
  met_iff check_c3cbbfd622d8_66 e
example : tests check_c3cbbfd622d8_66 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十四条（节选）　雄安新区应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，
遵照依据核对
-/
def check_c3cbbfd622d8_74 : Rule := ⟨"雄安新区", .source, "按照", "鼓励创新的原则", "对新技术、新产业、新业态、新模式等实行包容审慎监管"⟩
theorem rule_c3cbbfd622d8_74 (e : Evidence) :
    review check_c3cbbfd622d8_74 e = .met ↔ fulfilled check_c3cbbfd622d8_74 e :=
  met_iff check_c3cbbfd622d8_74 e
example : tests check_c3cbbfd622d8_74 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

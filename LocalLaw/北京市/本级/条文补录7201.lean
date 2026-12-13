import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第九条（节选）　本市建立北京历史文化名城保护资金多渠道筹集机制。
制度建设动作核对
-/
def check_dfbd274d6aa0_9 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "北京历史文化名城保护资金多渠道筹集机制"⟩
theorem rule_dfbd274d6aa0_9 (e : Evidence) :
    review check_dfbd274d6aa0_9 e = .matched ↔ confirmed check_dfbd274d6aa0_9 e :=
  matched_iff check_dfbd274d6aa0_9 e
example : tests check_dfbd274d6aa0_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十九条（节选）　本市建立健全知识产权保护体系，
制度建立和完善分项核对
-/
def check_a06ed38236a5_59 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "知识产权保护体系"⟩
theorem rule_a06ed38236a5_59 (e : Evidence) :
    review check_a06ed38236a5_59 e = .matched ↔ confirmed check_a06ed38236a5_59 e :=
  matched_iff check_a06ed38236a5_59 e
example : tests check_a06ed38236a5_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十四条（节选）　本市建立健全有利于城市副中心建设发展的财政保障政策体系。
制度建立和完善分项核对
-/
def check_a6bfe7439702_14 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "有利于城市副中心建设发展的财政保障政策体系"⟩
theorem rule_a6bfe7439702_14 (e : Evidence) :
    review check_a6bfe7439702_14 e = .matched ↔ confirmed check_a6bfe7439702_14 e :=
  matched_iff check_a6bfe7439702_14 e
example : tests check_a6bfe7439702_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第十二条（节选）　本市建立专利保护工作协调机制，
制度建设动作核对
-/
def check_a8bf81800eda_12 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "专利保护工作协调机制"⟩
theorem rule_a8bf81800eda_12 (e : Evidence) :
    review check_a8bf81800eda_12 e = .matched ↔ confirmed check_a8bf81800eda_12 e :=
  matched_iff check_a8bf81800eda_12 e
example : tests check_a8bf81800eda_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第九条（节选）　本市建立和完善有利于合理调控人口数量、人口年龄结构、人口分布的政策及制度，
制度建立和完善分项核对
-/
def check_5640cfd8d364_9 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "有利于合理调控人口数量、人口年龄结构、人口分布的政策及制度"⟩
theorem rule_5640cfd8d364_9 (e : Evidence) :
    review check_5640cfd8d364_9 e = .matched ↔ confirmed check_5640cfd8d364_9 e :=
  matched_iff check_5640cfd8d364_9 e
example : tests check_5640cfd8d364_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十一条（节选）　本市建立婚前保健、孕产期保健制度，
制度建设动作核对
-/
def check_5640cfd8d364_31 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "婚前保健、孕产期保健制度"⟩
theorem rule_5640cfd8d364_31 (e : Evidence) :
    review check_5640cfd8d364_31 e = .matched ↔ confirmed check_5640cfd8d364_31 e :=
  matched_iff check_5640cfd8d364_31 e
example : tests check_5640cfd8d364_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六条（节选）　本市完善营商环境监测评价制度。
制度建设动作核对
-/
def check_00d0640f5c72_6 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "营商环境监测评价制度"⟩
theorem rule_00d0640f5c72_6 (e : Evidence) :
    review check_00d0640f5c72_6 e = .matched ↔ confirmed check_00d0640f5c72_6 e :=
  matched_iff check_00d0640f5c72_6 e
example : tests check_00d0640f5c72_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十七条（节选）　市人力资源和社会保障部门建立健全人力资源服务体制机制，
制度建立和完善分项核对
-/
def check_00d0640f5c72_17 : Rule :=
  ⟨"市人力资源和社会保障部门", .stated, "", .establish, (some .strengthen), "人力资源服务体制机制"⟩
theorem rule_00d0640f5c72_17 (e : Evidence) :
    review check_00d0640f5c72_17 e = .matched ↔ confirmed check_00d0640f5c72_17 e :=
  matched_iff check_00d0640f5c72_17 e
example : tests check_00d0640f5c72_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十四条（节选）　本市建立市、区、街道和乡镇政务服务体系，
制度建设动作核对
-/
def check_00d0640f5c72_34 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "市、区、街道和乡镇政务服务体系"⟩
theorem rule_00d0640f5c72_34 (e : Evidence) :
    review check_00d0640f5c72_34 e = .matched ↔ confirmed check_00d0640f5c72_34 e :=
  matched_iff check_00d0640f5c72_34 e
example : tests check_00d0640f5c72_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十八条（节选）　本市实行行政许可事项清单管理制度，
制度运行与推行核对
-/
def check_00d0640f5c72_38 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "行政许可事项清单管理制度"⟩
theorem rule_00d0640f5c72_38 (e : Evidence) :
    review check_00d0640f5c72_38 e = .matched ↔ confirmed check_00d0640f5c72_38 e :=
  matched_iff check_00d0640f5c72_38 e
example : tests check_00d0640f5c72_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第六十一条（节选）　本市建立住房租赁信用管理制度，
制度建设动作核对
-/
def check_22d355d9b812_61 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "住房租赁信用管理制度"⟩
theorem rule_22d355d9b812_61 (e : Evidence) :
    review check_22d355d9b812_61 e = .matched ↔ confirmed check_22d355d9b812_61 e :=
  matched_iff check_22d355d9b812_61 e
example : tests check_22d355d9b812_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十一条（节选）　体育部门对公共体育设施和居住区配套体育设施实行年检制度。
制度运行与推行核对
-/
def check_4ef847ad2add_21 : Rule :=
  ⟨"体育部门对公共体育设施和居住区配套体育设施", .stated, "", .operate, none, "年检制度"⟩
theorem rule_4ef847ad2add_21 (e : Evidence) :
    review check_4ef847ad2add_21 e = .matched ↔ confirmed check_4ef847ad2add_21 e :=
  matched_iff check_4ef847ad2add_21 e
example : tests check_4ef847ad2add_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十六条（节选）　本市建立政府、金融机构、中小企业的常态化对接交流机制和金融服务快速响应机制。
制度建设动作核对
-/
def check_6c2c6488da41_26 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "政府、金融机构、中小企业的常态化对接交流机制和金融服务快速响应机制"⟩
theorem rule_6c2c6488da41_26 (e : Evidence) :
    review check_6c2c6488da41_26 e = .matched ↔ confirmed check_6c2c6488da41_26 e :=
  matched_iff check_6c2c6488da41_26 e
example : tests check_6c2c6488da41_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第八条（节选）　本市建立健全以增加知识价值为导向的科技成果权益分配机制，
制度建立和完善分项核对
-/
def check_832c2986d018_8 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "以增加知识价值为导向的科技成果权益分配机制"⟩
theorem rule_832c2986d018_8 (e : Evidence) :
    review check_832c2986d018_8 e = .matched ↔ confirmed check_832c2986d018_8 e :=
  matched_iff check_832c2986d018_8 e
example : tests check_832c2986d018_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十八条（节选）　本市建立知识产权公共服务体系，
制度建设动作核对
-/
def check_832c2986d018_38 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "知识产权公共服务体系"⟩
theorem rule_832c2986d018_38 (e : Evidence) :
    review check_832c2986d018_38 e = .matched ↔ confirmed check_832c2986d018_38 e :=
  matched_iff check_832c2986d018_38 e
example : tests check_832c2986d018_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六条（节选）　国家机关信访工作实行领导责任制。
制度运行与推行核对
-/
def check_dc11849470fc_6 : Rule :=
  ⟨"国家机关信访工作", .stated, "", .operate, none, "领导责任制"⟩
theorem rule_dc11849470fc_6 (e : Evidence) :
    review check_dc11849470fc_6 e = .matched ↔ confirmed check_dc11849470fc_6 e :=
  matched_iff check_dc11849470fc_6 e
example : tests check_dc11849470fc_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十条（节选）　本市建立信访工作联席会议制度，
制度建设动作核对
-/
def check_dc11849470fc_10 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "信访工作联席会议制度"⟩
theorem rule_dc11849470fc_10 (e : Evidence) :
    review check_dc11849470fc_10 e = .matched ↔ confirmed check_dc11849470fc_10 e :=
  matched_iff check_dc11849470fc_10 e
example : tests check_dc11849470fc_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十八条（节选）　本市对符合条件的具有公共性、大众性的健身消费项目和设施实行健身消费管理，
制度运行与推行核对
-/
def check_a0ef8dd9b933_38 : Rule :=
  ⟨"本市对符合条件的具有公共性、大众性的健身消费项目和设施", .stated, "", .operate, none, "健身消费管理"⟩
theorem rule_a0ef8dd9b933_38 (e : Evidence) :
    review check_a0ef8dd9b933_38 e = .matched ↔ confirmed check_a0ef8dd9b933_38 e :=
  matched_iff check_a0ef8dd9b933_38 e
example : tests check_a0ef8dd9b933_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第六条（节选）　本市公园实行分级、分类管理。
制度运行与推行核对
-/
def check_ddf273c16e37_6 : Rule :=
  ⟨"本市公园", .stated, "", .operate, none, "分级、分类管理"⟩
theorem rule_ddf273c16e37_6 (e : Evidence) :
    review check_ddf273c16e37_6 e = .matched ↔ confirmed check_ddf273c16e37_6 e :=
  matched_iff check_ddf273c16e37_6 e
example : tests check_ddf273c16e37_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十二条（节选）　本市建立健全养老服务统计监测和信息发布制度，
制度建立和完善分项核对
-/
def check_a5d1e412c3da_12 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "养老服务统计监测和信息发布制度"⟩
theorem rule_a5d1e412c3da_12 (e : Evidence) :
    review check_a5d1e412c3da_12 e = .matched ↔ confirmed check_a5d1e412c3da_12 e :=
  matched_iff check_a5d1e412c3da_12 e
example : tests check_a5d1e412c3da_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十条（节选）　农村集体资产实行民主管理，
制度运行与推行核对
-/
def check_e89f1cef2b5d_20 : Rule :=
  ⟨"农村集体资产", .stated, "", .operate, none, "民主管理"⟩
theorem rule_e89f1cef2b5d_20 (e : Evidence) :
    review check_e89f1cef2b5d_20 e = .matched ↔ confirmed check_e89f1cef2b5d_20 e :=
  matched_iff check_e89f1cef2b5d_20 e
example : tests check_e89f1cef2b5d_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第七条（节选）　本市与天津市、河北省等地区建立健全可再生能源开发利用协作机制，
制度建立和完善分项核对
-/
def check_b70f2588d1a3_7 : Rule :=
  ⟨"本市与天津市、河北省等地区", .stated, "", .establish, (some .strengthen), "可再生能源开发利用协作机制"⟩
theorem rule_b70f2588d1a3_7 (e : Evidence) :
    review check_b70f2588d1a3_7 e = .matched ↔ confirmed check_b70f2588d1a3_7 e :=
  matched_iff check_b70f2588d1a3_7 e
example : tests check_b70f2588d1a3_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第二十八条（节选）　本市建立可再生能源电力消纳责任权重考核机制。
制度建设动作核对
-/
def check_b70f2588d1a3_28 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "可再生能源电力消纳责任权重考核机制"⟩
theorem rule_b70f2588d1a3_28 (e : Evidence) :
    review check_b70f2588d1a3_28 e = .matched ↔ confirmed check_b70f2588d1a3_28 e :=
  matched_iff check_b70f2588d1a3_28 e
example : tests check_b70f2588d1a3_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第二条（节选）　制定机关为实施内部管理，
制度运行与推行核对
-/
def check_7b82e8237dfb_2 : Rule :=
  ⟨"制定机关为", .stated, "", .implement, none, "内部管理"⟩
theorem rule_7b82e8237dfb_2 (e : Evidence) :
    review check_7b82e8237dfb_2 e = .matched ↔ confirmed check_7b82e8237dfb_2 e :=
  matched_iff check_7b82e8237dfb_2 e
example : tests check_7b82e8237dfb_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第十五条（节选）　本市建立健全全域管控、分层分级、多规合一的规划编制体系，
制度建立和完善分项核对
-/
def check_6265f046b122_15 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "全域管控、分层分级、多规合一的规划编制体系"⟩
theorem rule_6265f046b122_15 (e : Evidence) :
    review check_6265f046b122_15 e = .matched ↔ confirmed check_6265f046b122_15 e :=
  matched_iff check_6265f046b122_15 e
example : tests check_6265f046b122_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第九条（节选）　本市建立城市更新专家委员会制度，
制度建设动作核对
-/
def check_491eeed24ef3_9 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "城市更新专家委员会制度"⟩
theorem rule_491eeed24ef3_9 (e : Evidence) :
    review check_491eeed24ef3_9 e = .matched ↔ confirmed check_491eeed24ef3_9 e :=
  matched_iff check_491eeed24ef3_9 e
example : tests check_491eeed24ef3_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十六条（节选）　本市建立健全调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，
制度建立和完善分项核对
-/
def check_2139762f0f55_26 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制"⟩
theorem rule_2139762f0f55_26 (e : Evidence) :
    review check_2139762f0f55_26 e = .matched ↔ confirmed check_2139762f0f55_26 e :=
  matched_iff check_2139762f0f55_26 e
example : tests check_2139762f0f55_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十二条（节选）　本市建立健全区域安全生产协同工作机制，
制度建立和完善分项核对
-/
def check_714a6aeecc12_12 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "区域安全生产协同工作机制"⟩
theorem rule_714a6aeecc12_12 (e : Evidence) :
    review check_714a6aeecc12_12 e = .matched ↔ confirmed check_714a6aeecc12_12 e :=
  matched_iff check_714a6aeecc12_12 e
example : tests check_714a6aeecc12_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十二条（节选）　本市建立健全安全生产督察考核制度，
制度建立和完善分项核对
-/
def check_714a6aeecc12_42 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "安全生产督察考核制度"⟩
theorem rule_714a6aeecc12_42 (e : Evidence) :
    review check_714a6aeecc12_42 e = .matched ↔ confirmed check_714a6aeecc12_42 e :=
  matched_iff check_714a6aeecc12_42 e
example : tests check_714a6aeecc12_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二条（节选）　本市实行九年义务教育制度。
制度运行与推行核对
-/
def check_92bcc0147d61_2 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "九年义务教育制度"⟩
theorem rule_92bcc0147d61_2 (e : Evidence) :
    review check_92bcc0147d61_2 e = .matched ↔ confirmed check_92bcc0147d61_2 e :=
  matched_iff check_92bcc0147d61_2 e
example : tests check_92bcc0147d61_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第五条（节选）　农业技术推广实行农业技术推广机构和农业科研单位、有关学校以及群众性科技组织、农民技术人员相结合的推广体系。
制度运行与推行核对
-/
def check_d0c79d6bb059_5 : Rule :=
  ⟨"农业技术推广", .stated, "", .operate, none, "农业技术推广机构和农业科研单位、有关学校以及群众性科技组织、农民技术人员相结合的推广体系"⟩
theorem rule_d0c79d6bb059_5 (e : Evidence) :
    review check_d0c79d6bb059_5 e = .matched ↔ confirmed check_d0c79d6bb059_5 e :=
  matched_iff check_d0c79d6bb059_5 e
example : tests check_d0c79d6bb059_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十七条（节选）　农业技术推广实行推广责任制。
制度运行与推行核对
-/
def check_d0c79d6bb059_17 : Rule :=
  ⟨"农业技术推广", .stated, "", .operate, none, "推广责任制"⟩
theorem rule_d0c79d6bb059_17 (e : Evidence) :
    review check_d0c79d6bb059_17 e = .matched ↔ confirmed check_d0c79d6bb059_17 e :=
  matched_iff check_d0c79d6bb059_17 e
example : tests check_d0c79d6bb059_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第四条（节选）　本市建立健全党建引领基层治理协调机制，
制度建立和完善分项核对
-/
def check_d951e40849cc_4 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "党建引领基层治理协调机制"⟩
theorem rule_d951e40849cc_4 (e : Evidence) :
    review check_d951e40849cc_4 e = .matched ↔ confirmed check_d951e40849cc_4 e :=
  matched_iff check_d951e40849cc_4 e
example : tests check_d951e40849cc_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第六条（节选）　工会建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_b6dee3f2f244_6 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_b6dee3f2f244_6 (e : Evidence) :
    review check_b6dee3f2f244_6 e = .matched ↔ confirmed check_b6dee3f2f244_6 e :=
  matched_iff check_b6dee3f2f244_6 e
example : tests check_b6dee3f2f244_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十七条（节选）　市、区人民政府建立政府与工会的联席会议制度，
制度建设动作核对
-/
def check_b6dee3f2f244_37 : Rule :=
  ⟨"市、区人民政府", .stated, "", .establish, none, "政府与工会的联席会议制度"⟩
theorem rule_b6dee3f2f244_37 (e : Evidence) :
    review check_b6dee3f2f244_37 e = .matched ↔ confirmed check_b6dee3f2f244_37 e :=
  matched_iff check_b6dee3f2f244_37 e
example : tests check_b6dee3f2f244_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第六条（节选）　本市建立文物普查制度。
制度建设动作核对
-/
def check_d7fd767c9e16_6 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "文物普查制度"⟩
theorem rule_d7fd767c9e16_6 (e : Evidence) :
    review check_d7fd767c9e16_6 e = .matched ↔ confirmed check_d7fd767c9e16_6 e :=
  matched_iff check_d7fd767c9e16_6 e
example : tests check_d7fd767c9e16_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第四条（节选）　本市建立健全党建引领基层治理协调机制，
制度建立和完善分项核对
-/
def check_7a1c3c943ebe_4 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "党建引领基层治理协调机制"⟩
theorem rule_7a1c3c943ebe_4 (e : Evidence) :
    review check_7a1c3c943ebe_4 e = .matched ↔ confirmed check_7a1c3c943ebe_4 e :=
  matched_iff check_7a1c3c943ebe_4 e
example : tests check_7a1c3c943ebe_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二条（节选）　市和区、县人民政府建立消费者权益保护办公会议制度，
制度建设动作核对
-/
def check_6a7f1ac0321c_2 : Rule :=
  ⟨"市和区、县人民政府", .stated, "", .establish, none, "消费者权益保护办公会议制度"⟩
theorem rule_6a7f1ac0321c_2 (e : Evidence) :
    review check_6a7f1ac0321c_2 e = .matched ↔ confirmed check_6a7f1ac0321c_2 e :=
  matched_iff check_6a7f1ac0321c_2 e
example : tests check_6a7f1ac0321c_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十条（节选）　本市建立有效的社会动员机制，
制度建设动作核对
-/
def check_c747a087ce4a_10 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "有效的社会动员机制"⟩
theorem rule_c747a087ce4a_10 (e : Evidence) :
    review check_c747a087ce4a_10 e = .matched ↔ confirmed check_c747a087ce4a_10 e :=
  matched_iff check_c747a087ce4a_10 e
example : tests check_c747a087ce4a_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十二条（节选）　本市建立矛盾纠纷排查调处制度，
制度建设动作核对
-/
def check_c747a087ce4a_22 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "矛盾纠纷排查调处制度"⟩
theorem rule_c747a087ce4a_22 (e : Evidence) :
    review check_c747a087ce4a_22 e = .matched ↔ confirmed check_c747a087ce4a_22 e :=
  matched_iff check_c747a087ce4a_22 e
example : tests check_c747a087ce4a_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十九条（节选）　本市建立专业监测和社会监测相结合的突发事件监测体系，
制度建设动作核对
-/
def check_c747a087ce4a_39 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "专业监测和社会监测相结合的突发事件监测体系"⟩
theorem rule_c747a087ce4a_39 (e : Evidence) :
    review check_c747a087ce4a_39 e = .matched ↔ confirmed check_c747a087ce4a_39 e :=
  matched_iff check_c747a087ce4a_39 e
example : tests check_c747a087ce4a_39 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十四条（节选）　本市建立突发事件应对档案管理制度，
制度建设动作核对
-/
def check_c747a087ce4a_64 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "突发事件应对档案管理制度"⟩
theorem rule_c747a087ce4a_64 (e : Evidence) :
    review check_c747a087ce4a_64 e = .matched ↔ confirmed check_c747a087ce4a_64 e :=
  matched_iff check_c747a087ce4a_64 e
example : tests check_c747a087ce4a_64 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第九条（节选）　市和区人民政府建立议事协调机制，
制度建设动作核对
-/
def check_5f0023bddd78_9 : Rule :=
  ⟨"市和区人民政府", .stated, "", .establish, none, "议事协调机制"⟩
theorem rule_5f0023bddd78_9 (e : Evidence) :
    review check_5f0023bddd78_9 e = .matched ↔ confirmed check_5f0023bddd78_9 e :=
  matched_iff check_5f0023bddd78_9 e
example : tests check_5f0023bddd78_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十七条（节选）　市统计部门建立健全能源统计制度和能源统计指标体系，
制度建立和完善分项核对
-/
def check_5f0023bddd78_17 : Rule :=
  ⟨"市统计部门", .stated, "", .establish, (some .strengthen), "能源统计制度和能源统计指标体系"⟩
theorem rule_5f0023bddd78_17 (e : Evidence) :
    review check_5f0023bddd78_17 e = .matched ↔ confirmed check_5f0023bddd78_17 e :=
  matched_iff check_5f0023bddd78_17 e
example : tests check_5f0023bddd78_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十九条（节选）　本市依法对机动车实行第三者责任强制保险制度，
制度运行与推行核对
-/
def check_b63be49b9f98_69 : Rule :=
  ⟨"本市依法对机动车", .stated, "", .operate, none, "第三者责任强制保险制度"⟩
theorem rule_b63be49b9f98_69 (e : Evidence) :
    review check_b63be49b9f98_69 e = .matched ↔ confirmed check_b63be49b9f98_69 e :=
  matched_iff check_b63be49b9f98_69 e
example : tests check_b63be49b9f98_69 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第二条（节选）　本市依法实行审计监督制度。
制度运行与推行核对
-/
def check_acffbde165ae_2 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "审计监督制度"⟩
theorem rule_acffbde165ae_2 (e : Evidence) :
    review check_acffbde165ae_2 e = .matched ↔ confirmed check_acffbde165ae_2 e :=
  matched_iff check_acffbde165ae_2 e
example : tests check_acffbde165ae_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十一条（节选）　行政管理部门和城市管理综合执法部门实行执法责任制度和过错追究制度。
制度运行与推行核对
-/
def check_eece1816ecf7_11 : Rule :=
  ⟨"行政管理部门和城市管理综合执法部门", .stated, "", .operate, none, "执法责任制度和过错追究制度"⟩
theorem rule_eece1816ecf7_11 (e : Evidence) :
    review check_eece1816ecf7_11 e = .matched ↔ confirmed check_eece1816ecf7_11 e :=
  matched_iff check_eece1816ecf7_11 e
example : tests check_eece1816ecf7_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十七条（节选）　本市建立健全建材供应链可追溯监督管理体系，
制度建立和完善分项核对
-/
def check_869b4067cc8c_37 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "建材供应链可追溯监督管理体系"⟩
theorem rule_869b4067cc8c_37 (e : Evidence) :
    review check_869b4067cc8c_37 e = .matched ↔ confirmed check_869b4067cc8c_37 e :=
  matched_iff check_869b4067cc8c_37 e
example : tests check_869b4067cc8c_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十四条（节选）　本市与天津市、河北省完善建筑绿色发展工作协同机制，
制度建设动作核对
-/
def check_869b4067cc8c_44 : Rule :=
  ⟨"本市与天津市、河北省", .stated, "", .improve, none, "建筑绿色发展工作协同机制"⟩
theorem rule_869b4067cc8c_44 (e : Evidence) :
    review check_869b4067cc8c_44 e = .matched ↔ confirmed check_869b4067cc8c_44 e :=
  matched_iff check_869b4067cc8c_44 e
example : tests check_869b4067cc8c_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第四十六条（节选）　本市完善建筑绿色发展信用管理制度，
制度建设动作核对
-/
def check_869b4067cc8c_46 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "建筑绿色发展信用管理制度"⟩
theorem rule_869b4067cc8c_46 (e : Evidence) :
    review check_869b4067cc8c_46 e = .matched ↔ confirmed check_869b4067cc8c_46 e :=
  matched_iff check_869b4067cc8c_46 e
example : tests check_869b4067cc8c_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五十一条（节选）　本市完善建筑领域参与本市碳排放权交易机制，
制度建设动作核对
-/
def check_869b4067cc8c_51 : Rule :=
  ⟨"本市", .stated, "", .improve, none, "建筑领域参与本市碳排放权交易机制"⟩
theorem rule_869b4067cc8c_51 (e : Evidence) :
    review check_869b4067cc8c_51 e = .matched ↔ confirmed check_869b4067cc8c_51 e :=
  matched_iff check_869b4067cc8c_51 e
example : tests check_869b4067cc8c_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十三条（节选）　本市建立健全大型社会活动志愿服务协调保障机制，
制度建立和完善分项核对
-/
def check_1c2eccfbe339_23 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "大型社会活动志愿服务协调保障机制"⟩
theorem rule_1c2eccfbe339_23 (e : Evidence) :
    review check_1c2eccfbe339_23 e = .matched ↔ confirmed check_1c2eccfbe339_23 e :=
  matched_iff check_1c2eccfbe339_23 e
example : tests check_1c2eccfbe339_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第三十六条（节选）　本市建立接诉即办工作容错纠错机制，
制度建设动作核对
-/
def check_d0b8878945dc_36 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "接诉即办工作容错纠错机制"⟩
theorem rule_d0b8878945dc_36 (e : Evidence) :
    review check_d0b8878945dc_36 e = .matched ↔ confirmed check_d0b8878945dc_36 e :=
  matched_iff check_d0b8878945dc_36 e
example : tests check_d0b8878945dc_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三十七条（节选）　本市建立新时代文明实践活动体系，
制度建设动作核对
-/
def check_f169fc7964b5_37 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "新时代文明实践活动体系"⟩
theorem rule_f169fc7964b5_37 (e : Evidence) :
    review check_f169fc7964b5_37 e = .matched ↔ confirmed check_f169fc7964b5_37 e :=
  matched_iff check_f169fc7964b5_37 e
example : tests check_f169fc7964b5_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第四十一条（节选）　本市建立健全北京榜样、道德模范等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制，
制度建立和完善分项核对
-/
def check_f169fc7964b5_41 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "北京榜样、道德模范等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制"⟩
theorem rule_f169fc7964b5_41 (e : Evidence) :
    review check_f169fc7964b5_41 e = .matched ↔ confirmed check_f169fc7964b5_41 e :=
  matched_iff check_f169fc7964b5_41 e
example : tests check_f169fc7964b5_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第二十五条（节选）　本市对旅行社组织团队旅游活动实行电子行程单管理。
制度运行与推行核对
-/
def check_4c578a87a59e_25 : Rule :=
  ⟨"本市对旅行社组织团队旅游活动", .stated, "", .operate, none, "电子行程单管理"⟩
theorem rule_4c578a87a59e_25 (e : Evidence) :
    review check_4c578a87a59e_25 e = .matched ↔ confirmed check_4c578a87a59e_25 e :=
  matched_iff check_4c578a87a59e_25 e
example : tests check_4c578a87a59e_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第三十一条（节选）　本市与天津市、河北省建立新车抽检抽查协同机制，
制度建设动作核对
-/
def check_bb673a918136_31 : Rule :=
  ⟨"本市与天津市、河北省", .stated, "", .establish, none, "新车抽检抽查协同机制"⟩
theorem rule_bb673a918136_31 (e : Evidence) :
    review check_bb673a918136_31 e = .matched ↔ confirmed check_bb673a918136_31 e :=
  matched_iff check_bb673a918136_31 e
example : tests check_bb673a918136_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第三十二条（节选）　本市与天津市、河北省共同实行非道路移动机械使用登记管理制度，
制度运行与推行核对
-/
def check_bb673a918136_32 : Rule :=
  ⟨"本市与天津市、河北省", .stated, "共同", .operate, none, "非道路移动机械使用登记管理制度"⟩
theorem rule_bb673a918136_32 (e : Evidence) :
    review check_bb673a918136_32 e = .matched ↔ confirmed check_bb673a918136_32 e :=
  matched_iff check_bb673a918136_32 e
example : tests check_bb673a918136_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第四条（节选）　本市对殡葬行业实行统一管理。
制度运行与推行核对
-/
def check_fcc798a40ffb_4 : Rule :=
  ⟨"本市对殡葬行业", .stated, "", .operate, none, "统一管理"⟩
theorem rule_fcc798a40ffb_4 (e : Evidence) :
    review check_fcc798a40ffb_4 e = .matched ↔ confirmed check_fcc798a40ffb_4 e :=
  matched_iff check_fcc798a40ffb_4 e
example : tests check_fcc798a40ffb_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十四条（节选）　本市建立永定河流域水生态监测机制，
制度建设动作核对
-/
def check_a1d28a3cc3d7_44 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "永定河流域水生态监测机制"⟩
theorem rule_a1d28a3cc3d7_44 (e : Evidence) :
    review check_a1d28a3cc3d7_44 e = .matched ↔ confirmed check_a1d28a3cc3d7_44 e :=
  matched_iff check_a1d28a3cc3d7_44 e
example : tests check_a1d28a3cc3d7_44 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五条（节选）　市、区人民政府应急管理部门对本行政区域内的消防工作实施监督管理，
制度运行与推行核对
-/
def check_e9ae54ac125c_5 : Rule :=
  ⟨"市、区人民政府应急管理部门对本行政区域内的消防工作", .stated, "", .implement, none, "监督管理"⟩
theorem rule_e9ae54ac125c_5 (e : Evidence) :
    review check_e9ae54ac125c_5 e = .matched ↔ confirmed check_e9ae54ac125c_5 e :=
  matched_iff check_e9ae54ac125c_5 e
example : tests check_e9ae54ac125c_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第十四条（节选）　本市建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，
制度建立和完善分项核对
-/
def check_f6387d871123_14 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制"⟩
theorem rule_f6387d871123_14 (e : Evidence) :
    review check_f6387d871123_14 e = .matched ↔ confirmed check_f6387d871123_14 e :=
  matched_iff check_f6387d871123_14 e
example : tests check_f6387d871123_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第三条（节选）　本市依法实行无偿献血制度。
制度运行与推行核对
-/
def check_04091771d681_3 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "无偿献血制度"⟩
theorem rule_04091771d681_3 (e : Evidence) :
    review check_04091771d681_3 e = .matched ↔ confirmed check_04091771d681_3 e :=
  matched_iff check_04091771d681_3 e
example : tests check_04091771d681_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第十一条（节选）　本市实行生态涵养区自然资源确权登记制度，
制度运行与推行核对
-/
def check_3c0366df0d92_11 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生态涵养区自然资源确权登记制度"⟩
theorem rule_3c0366df0d92_11 (e : Evidence) :
    review check_3c0366df0d92_11 e = .matched ↔ confirmed check_3c0366df0d92_11 e :=
  matched_iff check_3c0366df0d92_11 e
example : tests check_3c0366df0d92_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四十三条（节选）　本市建立生态涵养区与其他区区人民政府结对协作机制，
制度建设动作核对
-/
def check_3c0366df0d92_43 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "生态涵养区与其他区区人民政府结对协作机制"⟩
theorem rule_3c0366df0d92_43 (e : Evidence) :
    review check_3c0366df0d92_43 e = .matched ↔ confirmed check_3c0366df0d92_43 e :=
  matched_iff check_3c0366df0d92_43 e
example : tests check_3c0366df0d92_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十一条（节选）　本市实行生活垃圾处理社会监督员制度。
制度运行与推行核对
-/
def check_1cbc7a1b3f49_61 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生活垃圾处理社会监督员制度"⟩
theorem rule_1cbc7a1b3f49_61 (e : Evidence) :
    review check_1cbc7a1b3f49_61 e = .matched ↔ confirmed check_1cbc7a1b3f49_61 e :=
  matched_iff check_1cbc7a1b3f49_61 e
example : tests check_1cbc7a1b3f49_61 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第二十五条（节选）　本市健全技术调查官制度。
制度建设动作核对
-/
def check_37cf4ece56e5_25 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "技术调查官制度"⟩
theorem rule_37cf4ece56e5_25 (e : Evidence) :
    review check_37cf4ece56e5_25 e = .matched ↔ confirmed check_37cf4ece56e5_25 e :=
  matched_iff check_37cf4ece56e5_25 e
example : tests check_37cf4ece56e5_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第六条（节选）　市人民政府建立政府主导、企业等多方参与的种子储备制度，
制度建设动作核对
-/
def check_ea7d5f1b9db0_6 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "政府主导、企业等多方参与的种子储备制度"⟩
theorem rule_ea7d5f1b9db0_6 (e : Evidence) :
    review check_ea7d5f1b9db0_6 e = .matched ↔ confirmed check_ea7d5f1b9db0_6 e :=
  matched_iff check_ea7d5f1b9db0_6 e
example : tests check_ea7d5f1b9db0_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十五条（节选）　市农业农村、园林绿化部门建立健全优良品种使用补贴机制，
制度建立和完善分项核对
-/
def check_ea7d5f1b9db0_45 : Rule :=
  ⟨"市农业农村、园林绿化部门", .stated, "", .establish, (some .strengthen), "优良品种使用补贴机制"⟩
theorem rule_ea7d5f1b9db0_45 (e : Evidence) :
    review check_ea7d5f1b9db0_45 e = .matched ↔ confirmed check_ea7d5f1b9db0_45 e :=
  matched_iff check_ea7d5f1b9db0_45 e
example : tests check_ea7d5f1b9db0_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第四十七条（节选）　农业农村、园林绿化部门建立健全种业监测机制，
制度建立和完善分项核对
-/
def check_ea7d5f1b9db0_47 : Rule :=
  ⟨"农业农村、园林绿化部门", .stated, "", .establish, (some .strengthen), "种业监测机制"⟩
theorem rule_ea7d5f1b9db0_47 (e : Evidence) :
    review check_ea7d5f1b9db0_47 e = .matched ↔ confirmed check_ea7d5f1b9db0_47 e :=
  matched_iff check_ea7d5f1b9db0_47 e
example : tests check_ea7d5f1b9db0_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十六条（节选）　市和区、县人民政府统计机构和有关部门建立健全统计资料存储备份机制，
制度建立和完善分项核对
-/
def check_a87a2afb3323_26 : Rule :=
  ⟨"市和区、县人民政府统计机构和有关部门", .stated, "", .establish, (some .strengthen), "统计资料存储备份机制"⟩
theorem rule_a87a2afb3323_26 (e : Evidence) :
    review check_a87a2afb3323_26 e = .matched ↔ confirmed check_a87a2afb3323_26 e :=
  matched_iff check_a87a2afb3323_26 e
example : tests check_a87a2afb3323_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第十八条（节选）　本市逐步完善职工养老保险制度，
制度建设动作核对
-/
def check_e5aafec255f5_18 : Rule :=
  ⟨"本市", .stated, "逐步", .improve, none, "职工养老保险制度"⟩
theorem rule_e5aafec255f5_18 (e : Evidence) :
    review check_e5aafec255f5_18 e = .matched ↔ confirmed check_e5aafec255f5_18 e :=
  matched_iff check_e5aafec255f5_18 e
example : tests check_e5aafec255f5_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十二条（节选）　本市农村逐步推行社会养老保险制度，
制度运行与推行核对
-/
def check_e5aafec255f5_22 : Rule :=
  ⟨"本市农村", .stated, "逐步", .promote, none, "社会养老保险制度"⟩
theorem rule_e5aafec255f5_22 (e : Evidence) :
    review check_e5aafec255f5_22 e = .matched ↔ confirmed check_e5aafec255f5_22 e :=
  matched_iff check_e5aafec255f5_22 e
example : tests check_e5aafec255f5_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第二十六条（节选）　本市对用水户实行分类管理，
制度运行与推行核对
-/
def check_a06122e15e49_26 : Rule :=
  ⟨"本市对用水户", .stated, "", .operate, none, "分类管理"⟩
theorem rule_a06122e15e49_26 (e : Evidence) :
    review check_a06122e15e49_26 e = .matched ↔ confirmed check_a06122e15e49_26 e :=
  matched_iff check_a06122e15e49_26 e
example : tests check_a06122e15e49_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

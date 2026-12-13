import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第十三条（节选）　对外商投资实行准入前国民待遇加负面清单管理制度。
制度运行与推行核对
-/
def check_691b26ad3739_13 : Rule :=
  ⟨"对外商投资", .stated, "", .operate, none, "准入前国民待遇加负面清单管理制度"⟩
theorem rule_691b26ad3739_13 (e : Evidence) :
    review check_691b26ad3739_13 e = .matched ↔ confirmed check_691b26ad3739_13 e :=
  matched_iff check_691b26ad3739_13 e
example : tests check_691b26ad3739_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十一条（节选）　供销合作社实行社员（代表）大会、理事会、监事会制度。
制度运行与推行核对
-/
def check_c61d383ebe2d_11 : Rule :=
  ⟨"供销合作社", .stated, "", .operate, none, "社员（代表）大会、理事会、监事会制度"⟩
theorem rule_c61d383ebe2d_11 (e : Evidence) :
    review check_c61d383ebe2d_11 e = .matched ↔ confirmed check_c61d383ebe2d_11 e :=
  matched_iff check_c61d383ebe2d_11 e
example : tests check_c61d383ebe2d_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十六条（节选）　农村公路建设项目实行施工许可制度。
制度运行与推行核对
-/
def check_9104310cc12f_16 : Rule :=
  ⟨"农村公路建设项目", .stated, "", .operate, none, "施工许可制度"⟩
theorem rule_9104310cc12f_16 (e : Evidence) :
    review check_9104310cc12f_16 e = .matched ↔ confirmed check_9104310cc12f_16 e :=
  matched_iff check_9104310cc12f_16 e
example : tests check_9104310cc12f_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第四条（节选）　本省建立健全规划体系，
制度建立和完善分项核对
-/
def check_d8803f276de1_4 : Rule :=
  ⟨"本省", .stated, "", .establish, (some .strengthen), "规划体系"⟩
theorem rule_d8803f276de1_4 (e : Evidence) :
    review check_d8803f276de1_4 e = .matched ↔ confirmed check_d8803f276de1_4 e :=
  matched_iff check_d8803f276de1_4 e
example : tests check_d8803f276de1_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二条（节选）　本省行政区域内实行基本农田保护制度。
制度运行与推行核对
-/
def check_f35c2731f1ab_2 : Rule :=
  ⟨"本省行政区域内", .stated, "", .operate, none, "基本农田保护制度"⟩
theorem rule_f35c2731f1ab_2 (e : Evidence) :
    review check_f35c2731f1ab_2 e = .matched ↔ confirmed check_f35c2731f1ab_2 e :=
  matched_iff check_f35c2731f1ab_2 e
example : tests check_f35c2731f1ab_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十五条（节选）　基本农田保护与管理实行责任制度，
制度运行与推行核对
-/
def check_f35c2731f1ab_15 : Rule :=
  ⟨"基本农田保护与管理", .stated, "", .operate, none, "责任制度"⟩
theorem rule_f35c2731f1ab_15 (e : Evidence) :
    review check_f35c2731f1ab_15 e = .matched ↔ confirmed check_f35c2731f1ab_15 e :=
  matched_iff check_f35c2731f1ab_15 e
example : tests check_f35c2731f1ab_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第五十三条（节选）　县级以上人民政府卫生健康部门依法健全食品安全风险监测机制。
制度建设动作核对
-/
def check_d03b0556b916_53 : Rule :=
  ⟨"县级以上人民政府卫生健康部门", .stated, "依法", .strengthen, none, "食品安全风险监测机制"⟩
theorem rule_d03b0556b916_53 (e : Evidence) :
    review check_d03b0556b916_53 e = .matched ↔ confirmed check_d03b0556b916_53 e :=
  matched_iff check_d03b0556b916_53 e
example : tests check_d03b0556b916_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第六条（节选）　县级以上人民政府应急管理部门依法对本行政区域内的安全生产工作实施综合监督管理，
制度运行与推行核对
-/
def check_7112b0c8b543_6 : Rule :=
  ⟨"县级以上人民政府应急管理部门依法对本行政区域内的安全生产工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_7112b0c8b543_6 (e : Evidence) :
    review check_7112b0c8b543_6 e = .matched ↔ confirmed check_7112b0c8b543_6 e :=
  matched_iff check_7112b0c8b543_6 e
example : tests check_7112b0c8b543_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第五条（节选）　安阳殷墟所在地县级以上人民政府文物主管部门对安阳殷墟保护工作实施监督管理。
制度运行与推行核对
-/
def check_76fb7f13717f_5 : Rule :=
  ⟨"安阳殷墟所在地县级以上人民政府文物主管部门对安阳殷墟保护工作", .stated, "", .implement, none, "监督管理"⟩
theorem rule_76fb7f13717f_5 (e : Evidence) :
    review check_76fb7f13717f_5 e = .matched ↔ confirmed check_76fb7f13717f_5 e :=
  matched_iff check_76fb7f13717f_5 e
example : tests check_76fb7f13717f_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《河南省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e0f340cc3
原文节选
第六条（节选）　省、省辖市人民政府分级建立种子贮备制度。
制度建设动作核对
-/
def check_58f859f8a158_6 : Rule :=
  ⟨"省、省辖市人民政府分级", .stated, "", .establish, none, "种子贮备制度"⟩
theorem rule_58f859f8a158_6 (e : Evidence) :
    review check_58f859f8a158_6 e = .matched ↔ confirmed check_58f859f8a158_6 e :=
  matched_iff check_58f859f8a158_6 e
example : tests check_58f859f8a158_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十七条（节选）　公共场所大型电视播放设施由县（市）以上广播电视行政部门实行行业管理。
制度运行与推行核对
-/
def check_ea0cb3dc4372_57 : Rule :=
  ⟨"公共场所大型电视播放设施由县（市）以上广播电视行政部门", .stated, "", .operate, none, "行业管理"⟩
theorem rule_ea0cb3dc4372_57 (e : Evidence) :
    review check_ea0cb3dc4372_57 e = .matched ↔ confirmed check_ea0cb3dc4372_57 e :=
  matched_iff check_ea0cb3dc4372_57 e
example : tests check_ea0cb3dc4372_57 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第九条（节选）　建设项目实行统一代码制度。
制度运行与推行核对
-/
def check_7e283fb819b8_9 : Rule :=
  ⟨"建设项目", .stated, "", .operate, none, "统一代码制度"⟩
theorem rule_7e283fb819b8_9 (e : Evidence) :
    review check_7e283fb819b8_9 e = .matched ↔ confirmed check_7e283fb819b8_9 e :=
  matched_iff check_7e283fb819b8_9 e
example : tests check_7e283fb819b8_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五十三条（节选）　县级以上人民政府住房和城乡建设主管部门与税务机关建立建筑市场活动相关信息共享交换机制，
制度建设动作核对
-/
def check_7e283fb819b8_53 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门与税务机关", .stated, "", .establish, none, "建筑市场活动相关信息共享交换机制"⟩
theorem rule_7e283fb819b8_53 (e : Evidence) :
    review check_7e283fb819b8_53 e = .matched ↔ confirmed check_7e283fb819b8_53 e :=
  matched_iff check_7e283fb819b8_53 e
example : tests check_7e283fb819b8_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十六条（节选）　建设工程实行质量保修制度。
制度运行与推行核对
-/
def check_904001405ac8_36 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量保修制度"⟩
theorem rule_904001405ac8_36 (e : Evidence) :
    review check_904001405ac8_36 e = .matched ↔ confirmed check_904001405ac8_36 e :=
  matched_iff check_904001405ac8_36 e
example : tests check_904001405ac8_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第五条（节选）　省人民政府建立标准化协调机制，
制度建设动作核对
-/
def check_e1751eec006a_5 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "标准化协调机制"⟩
theorem rule_e1751eec006a_5 (e : Evidence) :
    review check_e1751eec006a_5 e = .matched ↔ confirmed check_e1751eec006a_5 e :=
  matched_iff check_e1751eec006a_5 e
example : tests check_e1751eec006a_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第十三条（节选）　公众气象预报和灾害性天气警报依法实行统一发布制度。
制度运行与推行核对
-/
def check_62eec632d8a4_13 : Rule :=
  ⟨"公众气象预报和灾害性天气警报", .stated, "依法", .operate, none, "统一发布制度"⟩
theorem rule_62eec632d8a4_13 (e : Evidence) :
    review check_62eec632d8a4_13 e = .matched ↔ confirmed check_62eec632d8a4_13 e :=
  matched_iff check_62eec632d8a4_13 e
example : tests check_62eec632d8a4_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第十二条（节选）　水文情报预报实行向社会统一发布制度。
制度运行与推行核对
-/
def check_458597ad7836_12 : Rule :=
  ⟨"水文情报预报", .stated, "", .operate, none, "向社会统一发布制度"⟩
theorem rule_458597ad7836_12 (e : Evidence) :
    review check_458597ad7836_12 e = .matched ↔ confirmed check_458597ad7836_12 e :=
  matched_iff check_458597ad7836_12 e
example : tests check_458597ad7836_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十条（节选）　爱国卫生工作实行专业监督与群众监督、舆论监督相结合的社会监督制度。
制度运行与推行核对
-/
def check_7c426a115fcb_20 : Rule :=
  ⟨"爱国卫生工作", .stated, "", .operate, none, "专业监督与群众监督、舆论监督相结合的社会监督制度"⟩
theorem rule_7c426a115fcb_20 (e : Evidence) :
    review check_7c426a115fcb_20 e = .matched ↔ confirmed check_7c426a115fcb_20 e :=
  matched_iff check_7c426a115fcb_20 e
example : tests check_7c426a115fcb_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第八条（节选）　科学技术项目实行合同制、责任制，
制度运行与推行核对
-/
def check_5f8c0b41b568_8 : Rule :=
  ⟨"科学技术项目", .stated, "", .operate, none, "合同制、责任制"⟩
theorem rule_5f8c0b41b568_8 (e : Evidence) :
    review check_5f8c0b41b568_8 e = .matched ↔ confirmed check_5f8c0b41b568_8 e :=
  matched_iff check_5f8c0b41b568_8 e
example : tests check_5f8c0b41b568_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第十五条（节选）　企业建立健全职工技术培训制度，
制度建立和完善分项核对
-/
def check_5f8c0b41b568_15 : Rule :=
  ⟨"企业", .stated, "", .establish, (some .strengthen), "职工技术培训制度"⟩
theorem rule_5f8c0b41b568_15 (e : Evidence) :
    review check_5f8c0b41b568_15 e = .matched ↔ confirmed check_5f8c0b41b568_15 e :=
  matched_iff check_5f8c0b41b568_15 e
example : tests check_5f8c0b41b568_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十三条（节选）　省人民政府建立优秀科学技术专家评审制度。
制度建设动作核对
-/
def check_5f8c0b41b568_33 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "优秀科学技术专家评审制度"⟩
theorem rule_5f8c0b41b568_33 (e : Evidence) :
    review check_5f8c0b41b568_33 e = .matched ↔ confirmed check_5f8c0b41b568_33 e :=
  matched_iff check_5f8c0b41b568_33 e
example : tests check_5f8c0b41b568_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第四十五条（节选）　农业技术发展基金实行省、省辖市、县三级归口管理。
制度运行与推行核对
-/
def check_5f8c0b41b568_45 : Rule :=
  ⟨"农业技术发展基金", .stated, "", .operate, none, "省、省辖市、县三级归口管理"⟩
theorem rule_5f8c0b41b568_45 (e : Evidence) :
    review check_5f8c0b41b568_45 e = .matched ↔ confirmed check_5f8c0b41b568_45 e :=
  matched_iff check_5f8c0b41b568_45 e
example : tests check_5f8c0b41b568_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第五十条（节选）　各级人民政府和有关部门建立和完善科学技术奖励制度，
制度建立和完善分项核对
-/
def check_5f8c0b41b568_50 : Rule :=
  ⟨"各级人民政府和有关部门", .stated, "", .establish, (some .improve), "科学技术奖励制度"⟩
theorem rule_5f8c0b41b568_50 (e : Evidence) :
    review check_5f8c0b41b568_50 e = .matched ↔ confirmed check_5f8c0b41b568_50 e :=
  matched_iff check_5f8c0b41b568_50 e
example : tests check_5f8c0b41b568_50 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第十五条（节选）　河南省科学院实行院务会议制度。
制度运行与推行核对
-/
def check_beedab703199_15 : Rule :=
  ⟨"河南省科学院", .stated, "", .operate, none, "院务会议制度"⟩
theorem rule_beedab703199_15 (e : Evidence) :
    review check_beedab703199_15 e = .matched ↔ confirmed check_beedab703199_15 e :=
  matched_iff check_beedab703199_15 e
example : tests check_beedab703199_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第三十七条（节选）　会同有关部门建立密码安全监测预警、风险评估、信息通报、重大事项会商和分级响应等协作机制。
制度建设动作核对
-/
def check_01a0511e2fc0_37 : Rule :=
  ⟨"会同有关部门", .stated, "", .establish, none, "密码安全监测预警、风险评估、信息通报、重大事项会商和分级响应等协作机制"⟩
theorem rule_01a0511e2fc0_37 (e : Evidence) :
    review check_01a0511e2fc0_37 e = .matched ↔ confirmed check_01a0511e2fc0_37 e :=
  matched_iff check_01a0511e2fc0_37 e
example : tests check_01a0511e2fc0_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十二条（节选）　街道居民议事会议代表的产生实行民主推荐制度，
制度运行与推行核对
-/
def check_b24ce65ddeb5_12 : Rule :=
  ⟨"街道居民议事会议代表的产生", .stated, "", .operate, none, "民主推荐制度"⟩
theorem rule_b24ce65ddeb5_12 (e : Evidence) :
    review check_b24ce65ddeb5_12 e = .matched ↔ confirmed check_b24ce65ddeb5_12 e :=
  matched_iff check_b24ce65ddeb5_12 e
example : tests check_b24ce65ddeb5_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十五条（节选）　黄河河道管理全面推行河长+警长、河长+检察长等机制，
制度运行与推行核对
-/
def check_af5bc69ebd3e_55 : Rule :=
  ⟨"黄河河道管理", .stated, "全面", .promote, none, "河长+警长、河长+检察长等机制"⟩
theorem rule_af5bc69ebd3e_55 (e : Evidence) :
    review check_af5bc69ebd3e_55 e = .matched ↔ confirmed check_af5bc69ebd3e_55 e :=
  matched_iff check_af5bc69ebd3e_55 e
example : tests check_af5bc69ebd3e_55 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四条（节选）　各有关部门实行防汛岗位责任制。
制度运行与推行核对
-/
def check_ae42efeacc0d_4 : Rule :=
  ⟨"各有关部门", .stated, "", .operate, none, "防汛岗位责任制"⟩
theorem rule_ae42efeacc0d_4 (e : Evidence) :
    review check_ae42efeacc0d_4 e = .matched ↔ confirmed check_ae42efeacc0d_4 e :=
  matched_iff check_ae42efeacc0d_4 e
example : tests check_ae42efeacc0d_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第十四条（节选）　自治区人民政府在产业园区建立监督机制，
制度建设动作核对
-/
def check_d28d182bb973_14 : Rule :=
  ⟨"自治区人民政府在产业园区", .stated, "", .establish, none, "监督机制"⟩
theorem rule_d28d182bb973_14 (e : Evidence) :
    review check_d28d182bb973_14 e = .matched ↔ confirmed check_d28d182bb973_14 e :=
  matched_iff check_d28d182bb973_14 e
example : tests check_d28d182bb973_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十二条（节选）　北部湾经济区各设区的市建立区域协同立法机制，
制度建设动作核对
-/
def check_2448ebc1a6ee_42 : Rule :=
  ⟨"北部湾经济区各设区的市", .stated, "", .establish, none, "区域协同立法机制"⟩
theorem rule_2448ebc1a6ee_42 (e : Evidence) :
    review check_2448ebc1a6ee_42 e = .matched ↔ confirmed check_2448ebc1a6ee_42 e :=
  matched_iff check_2448ebc1a6ee_42 e
example : tests check_2448ebc1a6ee_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第三十八条（节选）　涉企经营许可事项依法实行分类管理。
制度运行与推行核对
-/
def check_07de1756cc35_38 : Rule :=
  ⟨"涉企经营许可事项", .stated, "依法", .operate, none, "分类管理"⟩
theorem rule_07de1756cc35_38 (e : Evidence) :
    review check_07de1756cc35_38 e = .matched ↔ confirmed check_07de1756cc35_38 e :=
  matched_iff check_07de1756cc35_38 e
example : tests check_07de1756cc35_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七条（节选）　自治区推行基本养老服务清单制度，
制度运行与推行核对
-/
def check_9d2660b36a4d_7 : Rule :=
  ⟨"自治区", .stated, "", .promote, none, "基本养老服务清单制度"⟩
theorem rule_9d2660b36a4d_7 (e : Evidence) :
    review check_9d2660b36a4d_7 e = .matched ↔ confirmed check_9d2660b36a4d_7 e :=
  matched_iff check_9d2660b36a4d_7 e
example : tests check_9d2660b36a4d_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十七条（节选）　各级自然资源行政主管部门实行巡回检查制度，
制度运行与推行核对
-/
def check_0955e979829f_17 : Rule :=
  ⟨"各级自然资源行政主管部门", .stated, "", .operate, none, "巡回检查制度"⟩
theorem rule_0955e979829f_17 (e : Evidence) :
    review check_0955e979829f_17 e = .matched ↔ confirmed check_0955e979829f_17 e :=
  matched_iff check_0955e979829f_17 e
example : tests check_0955e979829f_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十四条（节选）　城市管理综合执法部门应当建立权责清单制度，
制度建设动作核对
-/
def check_168518b7c9d2_14 : Rule :=
  ⟨"城市管理综合执法部门", .duty, "", .establish, none, "权责清单制度"⟩
theorem rule_168518b7c9d2_14 (e : Evidence) :
    review check_168518b7c9d2_14 e = .matched ↔ confirmed check_168518b7c9d2_14 e :=
  matched_iff check_168518b7c9d2_14 e
example : tests check_168518b7c9d2_14 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第十条（节选）　安全生产实行标准化管理，
制度运行与推行核对
-/
def check_5a84430c13b4_10 : Rule :=
  ⟨"安全生产", .stated, "", .operate, none, "标准化管理"⟩
theorem rule_5a84430c13b4_10 (e : Evidence) :
    review check_5a84430c13b4_10 e = .matched ↔ confirmed check_5a84430c13b4_10 e :=
  matched_iff check_5a84430c13b4_10 e
example : tests check_5a84430c13b4_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第四条（节选）　森林资源实行分类经营管理。
制度运行与推行核对
-/
def check_62b6d113b4d1_4 : Rule :=
  ⟨"森林资源", .stated, "", .operate, none, "分类经营管理"⟩
theorem rule_62b6d113b4d1_4 (e : Evidence) :
    review check_62b6d113b4d1_4 e = .matched ↔ confirmed check_62b6d113b4d1_4 e :=
  matched_iff check_62b6d113b4d1_4 e
example : tests check_62b6d113b4d1_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0d06b965137
原文节选
第六条（节选）　县级以上人民政府应当建立老年人状况调查统计制度，
制度建设动作核对
-/
def check_d3d3cafba063_6 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, none, "老年人状况调查统计制度"⟩
theorem rule_d3d3cafba063_6 (e : Evidence) :
    review check_d3d3cafba063_6 e = .matched ↔ confirmed check_d3d3cafba063_6 e :=
  matched_iff check_d3d3cafba063_6 e
example : tests check_d3d3cafba063_6 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第七条（节选）　巴马盘阳河流域生态环境保护实行流域县级以上人民政府目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_43f787d9297f_7 : Rule :=
  ⟨"巴马盘阳河流域生态环境保护", .stated, "", .operate, none, "流域县级以上人民政府目标责任制和考核评价制度"⟩
theorem rule_43f787d9297f_7 (e : Evidence) :
    review check_43f787d9297f_7 e = .matched ↔ confirmed check_43f787d9297f_7 e :=
  matched_iff check_43f787d9297f_7 e
example : tests check_43f787d9297f_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十一条（节选）　自治区建立健全保护投资者合法权益工作责任制，
制度建立和完善分项核对
-/
def check_589507efeda6_31 : Rule :=
  ⟨"自治区", .stated, "", .establish, (some .strengthen), "保护投资者合法权益工作责任制"⟩
theorem rule_589507efeda6_31 (e : Evidence) :
    review check_589507efeda6_31 e = .matched ↔ confirmed check_589507efeda6_31 e :=
  matched_iff check_589507efeda6_31 e
example : tests check_589507efeda6_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第十七条（节选）　县级以上人民政府应当建立健全气象灾害防御体系，
制度建立和完善分项核对
-/
def check_9444dac13ef7_17 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, (some .strengthen), "气象灾害防御体系"⟩
theorem rule_9444dac13ef7_17 (e : Evidence) :
    review check_9444dac13ef7_17 e = .matched ↔ confirmed check_9444dac13ef7_17 e :=
  matched_iff check_9444dac13ef7_17 e
example : tests check_9444dac13ef7_17 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .missing, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第二十四条（节选）　县级以上人民政府应当建立气象灾害防御快速响应机制，
制度建设动作核对
-/
def check_9f0c7729a1d4_24 : Rule :=
  ⟨"县级以上人民政府", .duty, "", .establish, none, "气象灾害防御快速响应机制"⟩
theorem rule_9f0c7729a1d4_24 (e : Evidence) :
    review check_9f0c7729a1d4_24 e = .matched ↔ confirmed check_9f0c7729a1d4_24 e :=
  matched_iff check_9f0c7729a1d4_24 e
example : tests check_9f0c7729a1d4_24 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .missing, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
原文节选
第十一条（节选）　湿地实行分级分类保护和管理。
制度运行与推行核对
-/
def check_36065208b626_11 : Rule :=
  ⟨"湿地", .stated, "", .operate, none, "分级分类保护和管理"⟩
theorem rule_36065208b626_11 (e : Evidence) :
    review check_36065208b626_11 e = .matched ↔ confirmed check_36065208b626_11 e :=
  matched_iff check_36065208b626_11 e
example : tests check_36065208b626_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十三条（节选）　自治区建立跨设区的市的重点区域、流域和海域的环境污染和生态破坏联合防治协调机制，
制度建设动作核对
-/
def check_bb557d6e4999_13 : Rule :=
  ⟨"自治区", .stated, "", .establish, none, "跨设区的市的重点区域、流域和海域的环境污染和生态破坏联合防治协调机制"⟩
theorem rule_bb557d6e4999_13 (e : Evidence) :
    review check_bb557d6e4999_13 e = .matched ↔ confirmed check_bb557d6e4999_13 e :=
  matched_iff check_bb557d6e4999_13 e
example : tests check_bb557d6e4999_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第十六条（节选）　自治区人民政府生态环境主管部门对自治区环境监测工作实施统一监督管理，
制度运行与推行核对
-/
def check_bb557d6e4999_16 : Rule :=
  ⟨"自治区人民政府生态环境主管部门对自治区环境监测工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_bb557d6e4999_16 (e : Evidence) :
    review check_bb557d6e4999_16 e = .matched ↔ confirmed check_bb557d6e4999_16 e :=
  matched_iff check_bb557d6e4999_16 e
example : tests check_bb557d6e4999_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第九条（节选）　矿产资源勘查实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_965f39e06827_9 : Rule :=
  ⟨"矿产资源勘查", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_965f39e06827_9 (e : Evidence) :
    review check_965f39e06827_9 e = .matched ↔ confirmed check_965f39e06827_9 e :=
  matched_iff check_965f39e06827_9 e
example : tests check_965f39e06827_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第六条（节选）　教育、民政、财政、司法行政等有关部门和单位以及共产主义青年团、妇女联合会等人民团体应当健全未成年人事务社会工作服务体系，
制度建设动作核对
-/
def check_7fb4ee274020_6 : Rule :=
  ⟨"教育、民政、财政、司法行政等有关部门和单位以及共产主义青年团、妇女联合会等人民团体", .duty, "", .strengthen, none, "未成年人事务社会工作服务体系"⟩
theorem rule_7fb4ee274020_6 (e : Evidence) :
    review check_7fb4ee274020_6 e = .matched ↔ confirmed check_7fb4ee274020_6 e :=
  matched_iff check_7fb4ee274020_6 e
example : tests check_7fb4ee274020_6 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .missing, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

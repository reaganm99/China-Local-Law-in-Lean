import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十六条（节选）　省人民政府专利管理部门建立技术调查官机制。
制度建设动作核对
-/
def check_aeb4c8f906f4_26 : Rule :=
  ⟨"省人民政府专利管理部门", .stated, "", .establish, none, "技术调查官机制"⟩
theorem rule_aeb4c8f906f4_26 (e : Evidence) :
    review check_aeb4c8f906f4_26 e = .matched ↔ confirmed check_aeb4c8f906f4_26 e :=
  matched_iff check_aeb4c8f906f4_26 e
example : tests check_aeb4c8f906f4_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第十五条（节选）　县级以上人民政府建立政府、金融机构、中小企业三方会商机制，
制度建设动作核对
-/
def check_a8c0584e3717_15 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "政府、金融机构、中小企业三方会商机制"⟩
theorem rule_a8c0584e3717_15 (e : Evidence) :
    review check_a8c0584e3717_15 e = .matched ↔ confirmed check_a8c0584e3717_15 e :=
  matched_iff check_a8c0584e3717_15 e
example : tests check_a8c0584e3717_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第六条（节选）　司法鉴定管理实行行政管理和行业管理相结合的制度。
制度运行与推行核对
-/
def check_10e746c3e530_6 : Rule :=
  ⟨"司法鉴定管理", .stated, "", .operate, none, "行政管理和行业管理相结合的制度"⟩
theorem rule_10e746c3e530_6 (e : Evidence) :
    review check_10e746c3e530_6 e = .matched ↔ confirmed check_10e746c3e530_6 e :=
  matched_iff check_10e746c3e530_6 e
example : tests check_10e746c3e530_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第二十四条（节选）　县级以上人民政府建立耕地保护激励机制，
制度建设动作核对
-/
def check_97e01ac587f5_24 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .establish, none, "耕地保护激励机制"⟩
theorem rule_97e01ac587f5_24 (e : Evidence) :
    review check_97e01ac587f5_24 e = .matched ↔ confirmed check_97e01ac587f5_24 e :=
  matched_iff check_97e01ac587f5_24 e
example : tests check_97e01ac587f5_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第五条（节选）　工会建立联系广泛、服务职工的工作体系，
制度建设动作核对
-/
def check_caa763980188_5 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工作体系"⟩
theorem rule_caa763980188_5 (e : Evidence) :
    review check_caa763980188_5 e = .matched ↔ confirmed check_caa763980188_5 e :=
  matched_iff check_caa763980188_5 e
example : tests check_caa763980188_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三条（节选）　水资源依法实行取水许可制度、有偿使用制度和节约用水制度。
制度运行与推行核对
-/
def check_df3cae04d503_3 : Rule :=
  ⟨"水资源", .stated, "依法", .operate, none, "取水许可制度、有偿使用制度和节约用水制度"⟩
theorem rule_df3cae04d503_3 (e : Evidence) :
    review check_df3cae04d503_3 e = .matched ↔ confirmed check_df3cae04d503_3 e :=
  matched_iff check_df3cae04d503_3 e
example : tests check_df3cae04d503_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第三十四条（节选）　用水实行总量控制和定额管理相结合的制度。
制度运行与推行核对
-/
def check_df3cae04d503_34 : Rule :=
  ⟨"用水", .stated, "", .operate, none, "总量控制和定额管理相结合的制度"⟩
theorem rule_df3cae04d503_34 (e : Evidence) :
    review check_df3cae04d503_34 e = .matched ↔ confirmed check_df3cae04d503_34 e :=
  matched_iff check_df3cae04d503_34 e
example : tests check_df3cae04d503_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第十二条（节选）　基础测绘实行分级管理。
制度运行与推行核对
-/
def check_21a7bf31c675_12 : Rule :=
  ⟨"基础测绘", .stated, "", .operate, none, "分级管理"⟩
theorem rule_21a7bf31c675_12 (e : Evidence) :
    review check_21a7bf31c675_12 e = .matched ↔ confirmed check_21a7bf31c675_12 e :=
  matched_iff check_21a7bf31c675_12 e
example : tests check_21a7bf31c675_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十七条（节选）　矿山企业应对地面陷落区、排土场、矸石山、尾矿库等建立检查制度，
制度建设动作核对
-/
def check_92ee84967417_17 : Rule :=
  ⟨"矿山企业应对地面陷落区、排土场、矸石山、尾矿库等", .stated, "", .establish, none, "检查制度"⟩
theorem rule_92ee84967417_17 (e : Evidence) :
    review check_92ee84967417_17 e = .matched ↔ confirmed check_92ee84967417_17 e :=
  matched_iff check_92ee84967417_17 e
example : tests check_92ee84967417_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第六条（节选）　本省实行节能目标责任制和节能考核评价制度。
制度运行与推行核对
-/
def check_c7cf16e358ea_6 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "节能目标责任制和节能考核评价制度"⟩
theorem rule_c7cf16e358ea_6 (e : Evidence) :
    review check_c7cf16e358ea_6 e = .matched ↔ confirmed check_c7cf16e358ea_6 e :=
  matched_iff check_c7cf16e358ea_6 e
example : tests check_c7cf16e358ea_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十八条（节选）　县级以上人民政府建设行政管理部门对本行政区域内的建设工程质量实施统一监督管理，
制度运行与推行核对
-/
def check_37664d9b87a1_28 : Rule :=
  ⟨"县级以上人民政府建设行政管理部门对本行政区域内的建设工程质量", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_37664d9b87a1_28 (e : Evidence) :
    review check_37664d9b87a1_28 e = .matched ↔ confirmed check_37664d9b87a1_28 e :=
  matched_iff check_37664d9b87a1_28 e
example : tests check_37664d9b87a1_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第三十三条（节选）　村民委员会成员实行任职回避制度。
制度运行与推行核对
-/
def check_a93a589f7836_33 : Rule :=
  ⟨"村民委员会成员", .stated, "", .operate, none, "任职回避制度"⟩
theorem rule_a93a589f7836_33 (e : Evidence) :
    review check_a93a589f7836_33 e = .matched ↔ confirmed check_a93a589f7836_33 e :=
  matched_iff check_a93a589f7836_33 e
example : tests check_a93a589f7836_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十五条（节选）　水利工程实行工程质量终身责任制。
制度运行与推行核对
-/
def check_a5ccae2ed23d_15 : Rule :=
  ⟨"水利工程", .stated, "", .operate, none, "工程质量终身责任制"⟩
theorem rule_a5ccae2ed23d_15 (e : Evidence) :
    review check_a5ccae2ed23d_15 e = .matched ↔ confirmed check_a5ccae2ed23d_15 e :=
  matched_iff check_a5ccae2ed23d_15 e
example : tests check_a5ccae2ed23d_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第三十一条（节选）　省人民政府标准化行政主管部门会同发展改革、工业和信息化等部门建立健全清洁能源产业发展标准体系，
制度建立和完善分项核对
-/
def check_949359fca10f_31 : Rule :=
  ⟨"省人民政府标准化行政主管部门会同发展改革、工业和信息化等部门", .stated, "", .establish, (some .strengthen), "清洁能源产业发展标准体系"⟩
theorem rule_949359fca10f_31 (e : Evidence) :
    review check_949359fca10f_31 e = .matched ↔ confirmed check_949359fca10f_31 e :=
  matched_iff check_949359fca10f_31 e
example : tests check_949359fca10f_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0474b5def73e0
原文节选
第四十三条（节选）　湿地保护工作实行目标责任制，
制度运行与推行核对
-/
def check_5b2da4494e73_43 : Rule :=
  ⟨"湿地保护工作", .stated, "", .operate, none, "目标责任制"⟩
theorem rule_5b2da4494e73_43 (e : Evidence) :
    review check_5b2da4494e73_43 e = .matched ↔ confirmed check_5b2da4494e73_43 e :=
  matched_iff check_5b2da4494e73_43 e
example : tests check_5b2da4494e73_43 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四条（节选）　矿业权实行有偿取得制度，
制度运行与推行核对
-/
def check_06a1ef19c08b_4 : Rule :=
  ⟨"矿业权", .stated, "", .operate, none, "有偿取得制度"⟩
theorem rule_06a1ef19c08b_4 (e : Evidence) :
    review check_06a1ef19c08b_4 e = .matched ↔ confirmed check_06a1ef19c08b_4 e :=
  matched_iff check_06a1ef19c08b_4 e
example : tests check_06a1ef19c08b_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第十一条（节选）　矿产资源的勘查实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_06a1ef19c08b_11 : Rule :=
  ⟨"矿产资源的勘查", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_06a1ef19c08b_11 (e : Evidence) :
    review check_06a1ef19c08b_11 e = .matched ↔ confirmed check_06a1ef19c08b_11 e :=
  matched_iff check_06a1ef19c08b_11 e
example : tests check_06a1ef19c08b_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十三条（节选）　矿产品销售实行统一发票制度。
制度运行与推行核对
-/
def check_06a1ef19c08b_53 : Rule :=
  ⟨"矿产品销售", .stated, "", .operate, none, "统一发票制度"⟩
theorem rule_06a1ef19c08b_53 (e : Evidence) :
    review check_06a1ef19c08b_53 e = .matched ↔ confirmed check_06a1ef19c08b_53 e :=
  matched_iff check_06a1ef19c08b_53 e
example : tests check_06a1ef19c08b_53 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第十九条（节选）　省人民政府科学技术行政部门会同有关部门建立和完善科技型企业、高新技术企业和创新型企业的认定制度，
制度建立和完善分项核对
-/
def check_522700cae99f_19 : Rule :=
  ⟨"省人民政府科学技术行政部门会同有关部门", .stated, "", .establish, (some .improve), "科技型企业、高新技术企业和创新型企业的认定制度"⟩
theorem rule_522700cae99f_19 (e : Evidence) :
    review check_522700cae99f_19 e = .matched ↔ confirmed check_522700cae99f_19 e :=
  matched_iff check_522700cae99f_19 e
example : tests check_522700cae99f_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第二十三条（节选）　地震预报意见实行统一发布制度。
制度运行与推行核对
-/
def check_53400582515a_23 : Rule :=
  ⟨"地震预报意见", .stated, "", .operate, none, "统一发布制度"⟩
theorem rule_53400582515a_23 (e : Evidence) :
    review check_53400582515a_23 e = .matched ↔ confirmed check_53400582515a_23 e :=
  matched_iff check_53400582515a_23 e
example : tests check_53400582515a_23 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十一条（节选）　县级以上人民政府财政部门建立健全重大政策、项目绩效跟踪机制，
制度建立和完善分项核对
-/
def check_90d2ae39de53_21 : Rule :=
  ⟨"县级以上人民政府财政部门", .stated, "", .establish, (some .strengthen), "重大政策、项目绩效跟踪机制"⟩
theorem rule_90d2ae39de53_21 (e : Evidence) :
    review check_90d2ae39de53_21 e = .matched ↔ confirmed check_90d2ae39de53_21 e :=
  matched_iff check_90d2ae39de53_21 e
example : tests check_90d2ae39de53_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第二十五条（节选）　县级以上人民政府财政部门建立重大政策、项目预算绩效评价机制，
制度建设动作核对
-/
def check_90d2ae39de53_25 : Rule :=
  ⟨"县级以上人民政府财政部门", .stated, "", .establish, none, "重大政策、项目预算绩效评价机制"⟩
theorem rule_90d2ae39de53_25 (e : Evidence) :
    review check_90d2ae39de53_25 e = .matched ↔ confirmed check_90d2ae39de53_25 e :=
  matched_iff check_90d2ae39de53_25 e
example : tests check_90d2ae39de53_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第九条（节选）　食品小作坊实行许可管理制度。
制度运行与推行核对
-/
def check_356f829d330f_9 : Rule :=
  ⟨"食品小作坊", .stated, "", .operate, none, "许可管理制度"⟩
theorem rule_356f829d330f_9 (e : Evidence) :
    review check_356f829d330f_9 e = .matched ↔ confirmed check_356f829d330f_9 e :=
  matched_iff check_356f829d330f_9 e
example : tests check_356f829d330f_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第六条（节选）　饮用水水源保护工作实行考核评价制度。
制度运行与推行核对
-/
def check_138ffd036f79_6 : Rule :=
  ⟨"饮用水水源保护工作", .stated, "", .operate, none, "考核评价制度"⟩
theorem rule_138ffd036f79_6 (e : Evidence) :
    review check_138ffd036f79_6 e = .matched ↔ confirmed check_138ffd036f79_6 e :=
  matched_iff check_138ffd036f79_6 e
example : tests check_138ffd036f79_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十一条（节选）　本省实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_138ffd036f79_11 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_138ffd036f79_11 (e : Evidence) :
    review check_138ffd036f79_11 e = .matched ↔ confirmed check_138ffd036f79_11 e :=
  matched_iff check_138ffd036f79_11 e
example : tests check_138ffd036f79_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十三条（节选）　省人民政府住房和城乡建设主管部门会同相关部门建立高原美丽城镇建设标准体系，
制度建设动作核对
-/
def check_c25e3eea7ada_13 : Rule :=
  ⟨"省人民政府住房和城乡建设主管部门会同相关部门", .stated, "", .establish, none, "高原美丽城镇建设标准体系"⟩
theorem rule_c25e3eea7ada_13 (e : Evidence) :
    review check_c25e3eea7ada_13 e = .matched ↔ confirmed check_c25e3eea7ada_13 e :=
  matched_iff check_c25e3eea7ada_13 e
example : tests check_c25e3eea7ada_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

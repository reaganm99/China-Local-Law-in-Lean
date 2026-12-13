import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十七条（节选）　农村公路建设项目实行工程监理制度。
制度运行与推行核对
-/
def check_d68e3d3cfcfe_17 : Rule :=
  ⟨"农村公路建设项目", .stated, "", .operate, none, "工程监理制度"⟩
theorem rule_d68e3d3cfcfe_17 (e : Evidence) :
    review check_d68e3d3cfcfe_17 e = .matched ↔ confirmed check_d68e3d3cfcfe_17 e :=
  matched_iff check_d68e3d3cfcfe_17 e
example : tests check_d68e3d3cfcfe_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第七条（节选）　司法鉴定管理实行行政管理和行业管理相结合的制度。
制度运行与推行核对
-/
def check_1e78d0a27883_7 : Rule :=
  ⟨"司法鉴定管理", .stated, "", .operate, none, "行政管理和行业管理相结合的制度"⟩
theorem rule_1e78d0a27883_7 (e : Evidence) :
    review check_1e78d0a27883_7 e = .matched ↔ confirmed check_1e78d0a27883_7 e :=
  matched_iff check_1e78d0a27883_7 e
example : tests check_1e78d0a27883_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三十八条（节选）　省人民政府建立城乡规划督察员制度。
制度建设动作核对
-/
def check_bba0e05a6b9b_38 : Rule :=
  ⟨"省人民政府", .stated, "", .establish, none, "城乡规划督察员制度"⟩
theorem rule_bba0e05a6b9b_38 (e : Evidence) :
    review check_bba0e05a6b9b_38 e = .matched ↔ confirmed check_bba0e05a6b9b_38 e :=
  matched_iff check_bba0e05a6b9b_38 e
example : tests check_bba0e05a6b9b_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第六条（节选）　县级以上人民政府生态环境主管部门对大气污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_7174976d2d29_6 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_7174976d2d29_6 (e : Evidence) :
    review check_7174976d2d29_6 e = .matched ↔ confirmed check_7174976d2d29_6 e :=
  matched_iff check_7174976d2d29_6 e
example : tests check_7174976d2d29_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四十一条（节选）　重点区域实行区域统筹、综合规划和联合防治等制度。
制度运行与推行核对
-/
def check_7174976d2d29_41 : Rule :=
  ⟨"重点区域", .stated, "", .operate, none, "区域统筹、综合规划和联合防治等制度"⟩
theorem rule_7174976d2d29_41 (e : Evidence) :
    review check_7174976d2d29_41 e = .matched ↔ confirmed check_7174976d2d29_41 e :=
  matched_iff check_7174976d2d29_41 e
example : tests check_7174976d2d29_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十二条（节选）　县级以上教育行政部门建立学前教育办园水平综合评价制度，
制度建设动作核对
-/
def check_f8a63c1ff232_42 : Rule :=
  ⟨"县级以上教育行政部门", .stated, "", .establish, none, "学前教育办园水平综合评价制度"⟩
theorem rule_f8a63c1ff232_42 (e : Evidence) :
    review check_f8a63c1ff232_42 e = .matched ↔ confirmed check_f8a63c1ff232_42 e :=
  matched_iff check_f8a63c1ff232_42 e
example : tests check_f8a63c1ff232_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第二条（节选）　本省实行九年义务教育制度。
制度运行与推行核对
-/
def check_e8176409a317_2 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "九年义务教育制度"⟩
theorem rule_e8176409a317_2 (e : Evidence) :
    review check_e8176409a317_2 e = .matched ↔ confirmed check_e8176409a317_2 e :=
  matched_iff check_e8176409a317_2 e
example : tests check_e8176409a317_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第四条（节选）　工会建立联系广泛、服务职工的工会工作体系，
制度建设动作核对
-/
def check_422f3b11db0d_4 : Rule :=
  ⟨"工会", .stated, "", .establish, none, "联系广泛、服务职工的工会工作体系"⟩
theorem rule_422f3b11db0d_4 (e : Evidence) :
    review check_422f3b11db0d_4 e = .matched ↔ confirmed check_422f3b11db0d_4 e :=
  matched_iff check_422f3b11db0d_4 e
example : tests check_422f3b11db0d_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第五条（节选）　广播电视管理实行检查制度。
制度运行与推行核对
-/
def check_729dd2e81900_5 : Rule :=
  ⟨"广播电视管理", .stated, "", .operate, none, "检查制度"⟩
theorem rule_729dd2e81900_5 (e : Evidence) :
    review check_729dd2e81900_5 e = .matched ↔ confirmed check_729dd2e81900_5 e :=
  matched_iff check_729dd2e81900_5 e
example : tests check_729dd2e81900_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十一条（节选）　建设工程实行监理制度。
制度运行与推行核对
-/
def check_5ef6de54a6c4_21 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "监理制度"⟩
theorem rule_5ef6de54a6c4_21 (e : Evidence) :
    review check_5ef6de54a6c4_21 e = .matched ↔ confirmed check_5ef6de54a6c4_21 e :=
  matched_iff check_5ef6de54a6c4_21 e
example : tests check_5ef6de54a6c4_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第四条（节选）　建设工程质量管理实行工程质量领导责任制。
制度运行与推行核对
-/
def check_4b13c7f8c6f2_4 : Rule :=
  ⟨"建设工程质量管理", .stated, "", .operate, none, "工程质量领导责任制"⟩
theorem rule_4b13c7f8c6f2_4 (e : Evidence) :
    review check_4b13c7f8c6f2_4 e = .matched ↔ confirmed check_4b13c7f8c6f2_4 e :=
  matched_iff check_4b13c7f8c6f2_4 e
example : tests check_4b13c7f8c6f2_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第三十三条（节选）　建设工程实行质量保修制度和保修保证金制度。
制度运行与推行核对
-/
def check_4b13c7f8c6f2_33 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "质量保修制度和保修保证金制度"⟩
theorem rule_4b13c7f8c6f2_33 (e : Evidence) :
    review check_4b13c7f8c6f2_33 e = .matched ↔ confirmed check_4b13c7f8c6f2_33 e :=
  matched_iff check_4b13c7f8c6f2_33 e
example : tests check_4b13c7f8c6f2_33 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848105a0721
原文节选
第六条（节选）　建设工程实行项目法人责任制，
制度运行与推行核对
-/
def check_1822cd00a144_6 : Rule :=
  ⟨"建设工程", .stated, "", .operate, none, "项目法人责任制"⟩
theorem rule_1822cd00a144_6 (e : Evidence) :
    review check_1822cd00a144_6 e = .matched ↔ confirmed check_1822cd00a144_6 e :=
  matched_iff check_1822cd00a144_6 e
example : tests check_1822cd00a144_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第七条（节选）　抚仙湖入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_825220ef7a38_7 : Rule :=
  ⟨"抚仙湖入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_825220ef7a38_7 (e : Evidence) :
    review check_825220ef7a38_7 e = .matched ↔ confirmed check_825220ef7a38_7 e :=
  matched_iff check_825220ef7a38_7 e
example : tests check_825220ef7a38_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第十八条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_825220ef7a38_18 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_825220ef7a38_18 (e : Evidence) :
    review check_825220ef7a38_18 e = .matched ↔ confirmed check_825220ef7a38_18 e :=
  matched_iff check_825220ef7a38_18 e
example : tests check_825220ef7a38_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第七条（节选）　星云湖入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_ca9129c41251_7 : Rule :=
  ⟨"星云湖入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_ca9129c41251_7 (e : Evidence) :
    review check_ca9129c41251_7 e = .matched ↔ confirmed check_ca9129c41251_7 e :=
  matched_iff check_ca9129c41251_7 e
example : tests check_ca9129c41251_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第二十条（节选）　城市建成区的市容环境卫生实行责任区制度。
制度运行与推行核对
-/
def check_1b5e79f708cb_20 : Rule :=
  ⟨"城市建成区的市容环境卫生", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_1b5e79f708cb_20 (e : Evidence) :
    review check_1b5e79f708cb_20 e = .matched ↔ confirmed check_1b5e79f708cb_20 e :=
  matched_iff check_1b5e79f708cb_20 e
example : tests check_1b5e79f708cb_20 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十八条（节选）　省机构编制管理机关根据国家批准的行政编制对全省行政编制实行总量管理；
制度运行与推行核对
-/
def check_9e3bf129cc3b_18 : Rule :=
  ⟨"省机构编制管理机关根据国家批准的行政编制对全省行政编制", .stated, "", .operate, none, "总量管理"⟩
theorem rule_9e3bf129cc3b_18 (e : Evidence) :
    review check_9e3bf129cc3b_18 e = .matched ↔ confirmed check_9e3bf129cc3b_18 e :=
  matched_iff check_9e3bf129cc3b_18 e
example : tests check_9e3bf129cc3b_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第七条（节选）　杞麓湖入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_3987c82b6028_7 : Rule :=
  ⟨"杞麓湖入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_3987c82b6028_7 (e : Evidence) :
    review check_3987c82b6028_7 e = .matched ↔ confirmed check_3987c82b6028_7 e :=
  matched_iff check_3987c82b6028_7 e
example : tests check_3987c82b6028_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第十九条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_3987c82b6028_19 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_3987c82b6028_19 (e : Evidence) :
    review check_3987c82b6028_19 e = .matched ↔ confirmed check_3987c82b6028_19 e :=
  matched_iff check_3987c82b6028_19 e
example : tests check_3987c82b6028_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十五条（节选）　杞麓湖实行禁渔区和禁渔期管理。
制度运行与推行核对
-/
def check_3987c82b6028_45 : Rule :=
  ⟨"杞麓湖", .stated, "", .operate, none, "禁渔区和禁渔期管理"⟩
theorem rule_3987c82b6028_45 (e : Evidence) :
    review check_3987c82b6028_45 e = .matched ↔ confirmed check_3987c82b6028_45 e :=
  matched_iff check_3987c82b6028_45 e
example : tests check_3987c82b6028_45 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七条（节选）　泸沽湖入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_73344a18beca_7 : Rule :=
  ⟨"泸沽湖入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_73344a18beca_7 (e : Evidence) :
    review check_73344a18beca_7 e = .matched ↔ confirmed check_73344a18beca_7 e :=
  matched_iff check_73344a18beca_7 e
example : tests check_73344a18beca_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十七条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_73344a18beca_17 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_73344a18beca_17 (e : Evidence) :
    review check_73344a18beca_17 e = .matched ↔ confirmed check_73344a18beca_17 e :=
  matched_iff check_73344a18beca_17 e
example : tests check_73344a18beca_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第三十一条（节选）　泸沽湖流域实行重点水污染物排放总量控制制度。
制度运行与推行核对
-/
def check_73344a18beca_31 : Rule :=
  ⟨"泸沽湖流域", .stated, "", .operate, none, "重点水污染物排放总量控制制度"⟩
theorem rule_73344a18beca_31 (e : Evidence) :
    review check_73344a18beca_31 e = .matched ↔ confirmed check_73344a18beca_31 e :=
  matched_iff check_73344a18beca_31 e
example : tests check_73344a18beca_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十条（节选）　泸沽湖保护治理实行目标责任制和考核评价制度。
制度运行与推行核对
-/
def check_73344a18beca_60 : Rule :=
  ⟨"泸沽湖保护治理", .stated, "", .operate, none, "目标责任制和考核评价制度"⟩
theorem rule_73344a18beca_60 (e : Evidence) :
    review check_73344a18beca_60 e = .matched ↔ confirmed check_73344a18beca_60 e :=
  matched_iff check_73344a18beca_60 e
example : tests check_73344a18beca_60 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十二条（节选）　省人民政府与四川省人民政府共同建立泸沽湖流域联席会议协调机制，
制度建设动作核对
-/
def check_73344a18beca_62 : Rule :=
  ⟨"省人民政府与四川省人民政府", .stated, "共同", .establish, none, "泸沽湖流域联席会议协调机制"⟩
theorem rule_73344a18beca_62 (e : Evidence) :
    review check_73344a18beca_62 e = .matched ↔ confirmed check_73344a18beca_62 e :=
  matched_iff check_73344a18beca_62 e
example : tests check_73344a18beca_62 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十七条（节选）　渔业船舶实行强制检验制度。
制度运行与推行核对
-/
def check_2d2efe5c1d31_27 : Rule :=
  ⟨"渔业船舶", .stated, "", .operate, none, "强制检验制度"⟩
theorem rule_2d2efe5c1d31_27 (e : Evidence) :
    review check_2d2efe5c1d31_27 e = .matched ↔ confirmed check_2d2efe5c1d31_27 e :=
  matched_iff check_2d2efe5c1d31_27 e
example : tests check_2d2efe5c1d31_27 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第八条（节选）　滇池入湖河道实行名录管理制度。
制度运行与推行核对
-/
def check_d6c95ee6fdca_8 : Rule :=
  ⟨"滇池入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_d6c95ee6fdca_8 (e : Evidence) :
    review check_d6c95ee6fdca_8 e = .matched ↔ confirmed check_d6c95ee6fdca_8 e :=
  matched_iff check_d6c95ee6fdca_8 e
example : tests check_d6c95ee6fdca_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第二十一条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_d6c95ee6fdca_21 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_d6c95ee6fdca_21 (e : Evidence) :
    review check_d6c95ee6fdca_21 e = .matched ↔ confirmed check_d6c95ee6fdca_21 e :=
  matched_iff check_d6c95ee6fdca_21 e
example : tests check_d6c95ee6fdca_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十五条（节选）　省人民政府生态环境主管部门对全省生态环境监测工作实施统一监督管理，
制度运行与推行核对
-/
def check_7c44ac69deaa_15 : Rule :=
  ⟨"省人民政府生态环境主管部门对全省生态环境监测工作", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_7c44ac69deaa_15 (e : Evidence) :
    review check_7c44ac69deaa_15 e = .matched ↔ confirmed check_7c44ac69deaa_15 e :=
  matched_iff check_7c44ac69deaa_15 e
example : tests check_7c44ac69deaa_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第七条（节选）　县级以上人民政府健全电力设施保护工作机制，
制度建设动作核对
-/
def check_b5cedd6ce132_7 : Rule :=
  ⟨"县级以上人民政府", .stated, "", .strengthen, none, "电力设施保护工作机制"⟩
theorem rule_b5cedd6ce132_7 (e : Evidence) :
    review check_b5cedd6ce132_7 e = .matched ↔ confirmed check_b5cedd6ce132_7 e :=
  matched_iff check_b5cedd6ce132_7 e
example : tests check_b5cedd6ce132_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第七条（节选）　矿产资源勘查实行统一的区块登记管理制度。
制度运行与推行核对
-/
def check_6f9021159113_7 : Rule :=
  ⟨"矿产资源勘查", .stated, "", .operate, none, "统一的区块登记管理制度"⟩
theorem rule_6f9021159113_7 (e : Evidence) :
    review check_6f9021159113_7 e = .matched ↔ confirmed check_6f9021159113_7 e :=
  matched_iff check_6f9021159113_7 e
example : tests check_6f9021159113_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第七条（节选）　程海入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_aa0082819e1f_7 : Rule :=
  ⟨"程海入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_aa0082819e1f_7 (e : Evidence) :
    review check_aa0082819e1f_7 e = .matched ↔ confirmed check_aa0082819e1f_7 e :=
  matched_iff check_aa0082819e1f_7 e
example : tests check_aa0082819e1f_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十七条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_aa0082819e1f_17 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_aa0082819e1f_17 (e : Evidence) :
    review check_aa0082819e1f_17 e = .matched ↔ confirmed check_aa0082819e1f_17 e :=
  matched_iff check_aa0082819e1f_17 e
example : tests check_aa0082819e1f_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第七条（节选）　县级以上人民政府林业草原行政主管部门对辖区内自然保护区实施监督管理。
制度运行与推行核对
-/
def check_8c9a3280ebba_7 : Rule :=
  ⟨"县级以上人民政府林业草原行政主管部门对辖区内自然保护区", .stated, "", .implement, none, "监督管理"⟩
theorem rule_8c9a3280ebba_7 (e : Evidence) :
    review check_8c9a3280ebba_7 e = .matched ↔ confirmed check_8c9a3280ebba_7 e :=
  matched_iff check_8c9a3280ebba_7 e
example : tests check_8c9a3280ebba_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第五十二条（节选）　省人民政府与邻省同级人民政府共同建立赤水河流域联席会议协调机制，
制度建设动作核对
-/
def check_b8ffb56a6d1d_52 : Rule :=
  ⟨"省人民政府与邻省同级人民政府", .stated, "共同", .establish, none, "赤水河流域联席会议协调机制"⟩
theorem rule_b8ffb56a6d1d_52 (e : Evidence) :
    review check_b8ffb56a6d1d_52 e = .matched ↔ confirmed check_b8ffb56a6d1d_52 e :=
  matched_iff check_b8ffb56a6d1d_52 e
example : tests check_b8ffb56a6d1d_52 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第七条（节选）　阳宗海入湖河道实行名录管理制度，
制度运行与推行核对
-/
def check_a6c1c93fcfac_7 : Rule :=
  ⟨"阳宗海入湖河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_a6c1c93fcfac_7 (e : Evidence) :
    review check_a6c1c93fcfac_7 e = .matched ↔ confirmed check_a6c1c93fcfac_7 e :=
  matched_iff check_a6c1c93fcfac_7 e
example : tests check_a6c1c93fcfac_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第十九条（节选）　生态保护核心区实行最严格的生态保护制度，
制度运行与推行核对
-/
def check_a6c1c93fcfac_19 : Rule :=
  ⟨"生态保护核心区", .stated, "", .operate, none, "最严格的生态保护制度"⟩
theorem rule_a6c1c93fcfac_19 (e : Evidence) :
    review check_a6c1c93fcfac_19 e = .matched ↔ confirmed check_a6c1c93fcfac_19 e :=
  matched_iff check_a6c1c93fcfac_19 e
example : tests check_a6c1c93fcfac_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
